#!/usr/bin/env python3
"""Python runner and input validator for prj-conflict-resolution-mediation."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "445",
  "slug": "prj-conflict-resolution-mediation",
  "title": "Mediating Cross-Team Disagreements Around Shared Goals",
  "description": "Provides a structured mediation protocol for resolving cross-team priority clashes, architectural disputes, and interpersonal friction using shared outcomes and objective trade-offs.",
  "category": "Operations, Projects & Leadership",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Contested Issue",
      "detail": "The specific decision, resource conflict, or handoff causing friction."
    },
    {
      "field": "Parties & Perspectives",
      "detail": "Key leads on each side and their stated positions/constraints."
    },
    {
      "field": "Shared Superordinate Goal",
      "detail": "The overarching company KPI, customer outcome, or deadline both teams serve."
    },
    {
      "field": "Decision Authority",
      "detail": "Who holds final tie-breaking authority if consensus is not reached."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Conduct Brief Pre-Mediation 1:1 Discovery",
      "actions": [
        "Speak with each lead separately for 15 minutes to understand their constraints, fears, and non-negotiables.",
        "Check whether the conflict is a facts disagreement, a goals/incentives clash, or a communication breakdown."
      ]
    },
    {
      "stepTitle": "Frame the Shared Goal and Ground Rules",
      "actions": [
        "Open the joint session by stating the shared customer/business goal and setting ground rules (no interrupting, speak from data/impact, focus forward).",
        "Clarify up front whether the session aims for consensus or who the final Decision Maker ('D') is if deadlocked."
      ]
    },
    {
      "stepTitle": "Steel-Man Each Perspective and Map Trade-Offs",
      "actions": [
        "Have each side summarize the other side's core constraints to confirm mutual understanding.",
        "List concrete options (A, B, Hybrid C) side-by-side against impact, cost, risk, and timeline."
      ]
    },
    {
      "stepTitle": "Converge on a Decision or Time-Boxed Experiment",
      "actions": [
        "Look for integrative solutions (e.g., phased rollout, SLA swap, or 2-week A/B pilot) that satisfy both teams' core interests.",
        "If deadlocked, have the designated Decision Maker make the call cleanly and state the rationale."
      ]
    },
    {
      "stepTitle": "Document Commitments and Follow-Up Check",
      "actions": [
        "Write down the agreed decision, each team's concrete next actions, and how success will be measured.",
        "Schedule a 15-minute check-in 2 weeks later to verify the agreement is holding."
      ]
    }
  ],
  "rules": [
    "Steel-Man Rule: neither side may counter-argue until they can state the other party's constraint to their satisfaction.",
    "Escalation Time-Box: if a cross-team disagreement is unresolved after 2 working sessions (or 5 business days), escalate to the common leader for a tie-break.",
    "Disagree & Commit Standard: dissent is voiced inside the room; outside the room, both leads communicate one unified plan."
  ],
  "pitfalls": [
    "Letting teams argue over Slack for weeks, where tone is misread and positions harden.",
    "Splitting the difference with a watered-down compromise that fails both teams' goals.",
    "Mediating without clarifying who holds tie-breaking authority if agreement fails."
  ],
  "checklist": [
    "Pre-mediation 1:1 intake notes (interests, constraints, facts vs. goals).",
    "Options & Trade-Offs Comparison Table.",
    "Written Decision & Commitment Log with owners and dates.",
    "2-week follow-up check-in on calendar."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
