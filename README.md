# Mediating Cross-Team Disagreements Around Shared Goals (Hòa giải xung đột liên nhóm xoay quanh mục tiêu chung)

> **Category / Danh mục:** Operations, Projects & Leadership | **Repository:** `vbc-official/prj-conflict-resolution-mediation` | **License:** MIT

- **EN:** Provides a structured mediation protocol for resolving cross-team priority clashes, architectural disputes, and interpersonal friction using shared outcomes and objective trade-offs.
- **VI:** **Hòa giải xung đột liên nhóm xoay quanh mục tiêu chung** - Cung cấp quy trình hòa giải có cấu trúc để giải quyết va chạm ưu tiên liên phòng ban, tranh luận kiến trúc và mâu thuẫn cá nhân dựa trên kết quả chung và đánh đổi khách quan.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Mediating Cross-Team Disagreements Around Shared Goals** (**Hòa giải xung đột liên nhóm xoay quanh mục tiêu chung**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Two peer teams (e.g., Product vs. Engineering, Sales vs. Ops) are deadlocked on priorities, ownership, or standards.
- A disagreement has escalated from productive debate into personal tension, passive-aggressive Slack threads, or stalled work.
- A leader or neutral peer is asked to mediate a contested decision with a clear deadline.

**Sample Prompts (EN / VI):**
- *"Use `prj-conflict-resolution-mediation` to execute Mediating Cross-Team Disagreements Around Shared Goals for my current project."*
- *"Áp dụng skill `prj-conflict-resolution-mediation` (Hòa giải xung đột liên nhóm xoay quanh mục tiêu chung) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Mediating Cross-Team Disagreements Around Shared Goals."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Separate people from the problem: assume positive intent and anchor both sides to the shared company/customer outcome.
- Surface underlying interests (why each side cares) rather than arguing entrenched positions (what each side demands).
- Disagree and commit: once a decision is made with clear rationale, both teams execute without backchannel undermining.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Contested Issue** | The specific decision, resource conflict, or handoff causing friction. |
| **Parties & Perspectives** | Key leads on each side and their stated positions/constraints. |
| **Shared Superordinate Goal** | The overarching company KPI, customer outcome, or deadline both teams serve. |
| **Decision Authority** | Who holds final tie-breaking authority if consensus is not reached. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Contested Issue": "<The specific decision, resource conflict, or han>",
  "Parties & Perspectives": "<Key leads on each side and their stated position>",
  "Shared Superordinate Goal": "<The overarching company KPI, customer outcome, o>",
  "Decision Authority": "<Who holds final tie-breaking authority if consen>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Conduct Brief Pre-Mediation 1:1 Discovery
  - Speak with each lead separately for 15 minutes to understand their constraints, fears, and non-negotiables.
  - Check whether the conflict is a facts disagreement, a goals/incentives clash, or a communication breakdown.

### Step 2: Frame the Shared Goal and Ground Rules
  - Open the joint session by stating the shared customer/business goal and setting ground rules (no interrupting, speak from data/impact, focus forward).
  - Clarify up front whether the session aims for consensus or who the final Decision Maker ('D') is if deadlocked.

### Step 3: Steel-Man Each Perspective and Map Trade-Offs
  - Have each side summarize the other side's core constraints to confirm mutual understanding.
  - List concrete options (A, B, Hybrid C) side-by-side against impact, cost, risk, and timeline.

### Step 4: Converge on a Decision or Time-Boxed Experiment
  - Look for integrative solutions (e.g., phased rollout, SLA swap, or 2-week A/B pilot) that satisfy both teams' core interests.
  - If deadlocked, have the designated Decision Maker make the call cleanly and state the rationale.

### Step 5: Document Commitments and Follow-Up Check
  - Write down the agreed decision, each team's concrete next actions, and how success will be measured.
  - Schedule a 15-minute check-in 2 weeks later to verify the agreement is holding.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Steel-Man Rule: neither side may counter-argue until they can state the other party's constraint to their satisfaction.
- Escalation Time-Box: if a cross-team disagreement is unresolved after 2 working sessions (or 5 business days), escalate to the common leader for a tie-break.
- Disagree & Commit Standard: dissent is voiced inside the room; outside the room, both leads communicate one unified plan.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Letting teams argue over Slack for weeks, where tone is misread and positions harden.
- [!] Splitting the difference with a watered-down compromise that fails both teams' goals.
- [!] Mediating without clarifying who holds tie-breaking authority if agreement fails.

### Verification Checklist
- [ ] Pre-mediation 1:1 intake notes (interests, constraints, facts vs. goals).
- [ ] Options & Trade-Offs Comparison Table.
- [ ] Written Decision & Commitment Log with owners and dates.
- [ ] 2-week follow-up check-in on calendar.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/prj-conflict-resolution-mediation.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\prj-conflict-resolution-mediation` (Windows) or `~/.gemini/config/plugins/prj-conflict-resolution-mediation` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/prj-conflict-resolution-mediation/` into `.agents/skills/prj-conflict-resolution-mediation` or `.claude/skills/prj-conflict-resolution-mediation`.

### Repository Layout / Cấu trúc tệp
```text
prj-conflict-resolution-mediation/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/prj-conflict-resolution-mediation/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
