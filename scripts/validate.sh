#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

QUICK_VALIDATE="${QUICK_VALIDATE:-$HOME/.codex/skills/.system/skill-creator/scripts/quick_validate.py}"

if [[ -f "$QUICK_VALIDATE" ]]; then
  python3 "$QUICK_VALIDATE" "$ROOT"
else
  python3 - "$ROOT" <<'PY'
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])
skill = root / "SKILL.md"
text = skill.read_text(encoding="utf-8")
match = re.match(r"^---\n(.*?)\n---", text, re.S)
if not match:
    raise SystemExit("SKILL.md missing YAML frontmatter")
frontmatter = match.group(1)
if not re.search(r"^name:\s*brand-differentiation-diagnosis\s*$", frontmatter, re.M):
    raise SystemExit("SKILL.md frontmatter missing expected name")
if not re.search(r"^description:\s*.+", frontmatter, re.M):
    raise SystemExit("SKILL.md frontmatter missing description")
print("Skill frontmatter looks valid")
PY
fi
python3 -m json.tool "$ROOT/test-prompts.json" >/dev/null
python3 -m json.tool "$ROOT/.claude-plugin/marketplace.json" >/dev/null

echo "brand-differentiation-diagnosis validation passed"
