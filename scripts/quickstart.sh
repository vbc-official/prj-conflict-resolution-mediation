#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="445"
SKILL_SLUG="prj-conflict-resolution-mediation"
REPO_URL="https://github.com/vbc-official/prj-conflict-resolution-mediation.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Contested Issue" "The specific decision, resource conflict, or handoff causing friction."
  printf '  - %s: %s\n' "Parties & Perspectives" "Key leads on each side and their stated positions/constraints."
  printf '  - %s: %s\n' "Shared Superordinate Goal" "The overarching company KPI, customer outcome, or deadline both teams serve."
  printf '  - %s: %s\n' "Decision Authority" "Who holds final tie-breaking authority if consensus is not reached."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Pre-mediation 1:1 intake notes (interests, constraints, facts vs. goals)."
  printf '%s\n' "2. [ ] Options & Trade-Offs Comparison Table."
  printf '%s\n' "3. [ ] Written Decision & Commitment Log with owners and dates."
  printf '%s\n' "4. [ ] 2-week follow-up check-in on calendar."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
