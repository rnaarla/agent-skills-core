#!/usr/bin/env bash
# Verify the core skill install in all four locations.
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EXPECTED="$(find "$SCRIPT_DIR/skills" -mindepth 2 -maxdepth 2 -name SKILL.md | wc -l | tr -d ' ')"
echo "Expected core skills: $EXPECTED"
FAIL=0
for pair in "VS Code:$HOME/.copilot/skills" "Cursor:$HOME/.cursor/skills" \
            "Antigravity:$HOME/.gemini/config/skills" "Shared:$HOME/.agents/skills"; do
  label="${pair%%:*}"; target="${pair#*:}"
  if [ ! -d "$target" ]; then
    echo "$label: MISSING ($target)"; FAIL=1; continue
  fi
  count="$(find "$target" -mindepth 2 -maxdepth 2 -name SKILL.md | wc -l | tr -d ' ')"
  # The shared location may also contain a preserved microsoft-foundry skill.
  if [ "$label" = "Shared" ] && [ -d "$target/microsoft-foundry" ]; then
    echo "$label: $count top-level skills at $target (includes preserved microsoft-foundry)"
    count=$((count - 1))
  else
    echo "$label: $count top-level skills at $target"
  fi
  if [ "$count" -ne "$EXPECTED" ]; then
    echo "$label: MISMATCH, expected $EXPECTED core skills"; FAIL=1
  fi
done
# Every installed core skill must have a name matching its folder.
for skill_dir in "$SCRIPT_DIR"/skills/*/; do
  name="$(basename "$skill_dir")"
  if ! grep -q "^name: $name\$" "$skill_dir/SKILL.md"; then
    echo "INVALID: $name frontmatter name does not match folder"; FAIL=1
  fi
done
if [ "$FAIL" -eq 0 ]; then
  echo "Verification passed."
else
  echo "Verification FAILED. Re-run ./setup.sh" >&2
  exit 1
fi
