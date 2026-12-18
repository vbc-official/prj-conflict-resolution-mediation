import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
