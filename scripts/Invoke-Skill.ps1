<#
.SYNOPSIS
PowerShell runner for standalone skill repository prj-conflict-resolution-mediation.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/prj-conflict-resolution-mediation'
)

$ErrorActionPreference = 'Stop'
$SkillId = '445'
$SkillSlug = 'prj-conflict-resolution-mediation'
$RepoUrl = 'https://github.com/vbc-official/prj-conflict-resolution-mediation.git'

$RequiredInputs = @(
    @{ Field = 'Contested Issue'; Detail = 'The specific decision, resource conflict, or handoff causing friction.' },
    @{ Field = 'Parties & Perspectives'; Detail = 'Key leads on each side and their stated positions/constraints.' },
    @{ Field = 'Shared Superordinate Goal'; Detail = 'The overarching company KPI, customer outcome, or deadline both teams serve.' },
    @{ Field = 'Decision Authority'; Detail = 'Who holds final tie-breaking authority if consensus is not reached.' }
)
$Checklist = @(
    'Pre-mediation 1:1 intake notes (interests, constraints, facts vs. goals).',
    'Options & Trade-Offs Comparison Table.',
    'Written Decision & Commitment Log with owners and dates.',
    '2-week follow-up check-in on calendar.'
)

$WorkflowSteps = @(
    @{ Step = 'Conduct Brief Pre-Mediation 1:1 Discovery'; Actions = @('Speak with each lead separately for 15 minutes to understand their constraints, fears, and non-negotiables.', 'Check whether the conflict is a facts disagreement, a goals/incentives clash, or a communication breakdown.') },
    @{ Step = 'Frame the Shared Goal and Ground Rules'; Actions = @('Open the joint session by stating the shared customer/business goal and setting ground rules (no interrupting, speak from data/impact, focus forward).', 'Clarify up front whether the session aims for consensus or who the final Decision Maker (''D'') is if deadlocked.') },
    @{ Step = 'Steel-Man Each Perspective and Map Trade-Offs'; Actions = @('Have each side summarize the other side''s core constraints to confirm mutual understanding.', 'List concrete options (A, B, Hybrid C) side-by-side against impact, cost, risk, and timeline.') },
    @{ Step = 'Converge on a Decision or Time-Boxed Experiment'; Actions = @('Look for integrative solutions (e.g., phased rollout, SLA swap, or 2-week A/B pilot) that satisfy both teams'' core interests.', 'If deadlocked, have the designated Decision Maker make the call cleanly and state the rationale.') },
    @{ Step = 'Document Commitments and Follow-Up Check'; Actions = @('Write down the agreed decision, each team''s concrete next actions, and how success will be measured.', 'Schedule a 15-minute check-in 2 weeks later to verify the agreement is holding.') }
)
$Rules = @(
    'Steel-Man Rule: neither side may counter-argue until they can state the other party''s constraint to their satisfaction.',
    'Escalation Time-Box: if a cross-team disagreement is unresolved after 2 working sessions (or 5 business days), escalate to the common leader for a tie-break.',
    'Disagree & Commit Standard: dissent is voiced inside the room; outside the room, both leads communicate one unified plan.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Mediating Cross-Team Disagreements Around Shared Goals'
            Category = 'Operations, Projects & Leadership'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
