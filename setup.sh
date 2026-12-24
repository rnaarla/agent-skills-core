#!/usr/bin/env bash
# Install the 49 core agent skills for VS Code, Cursor, Antigravity, and the
# shared ~/.agents location. Safe to run repeatedly: existing skill folders
# are backed up with a timestamp before replacement, and a pre-existing
# microsoft-foundry skill in ~/.agents/skills is preserved.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_SKILLS="$SCRIPT_DIR/skills"
DRY_RUN=0
if [ "${1:-}" = "--dry-run" ]; then
  DRY_RUN=1
elif [ $# -gt 0 ]; then
  echo "Usage: $0 [--dry-run]" >&2
  exit 2
fi

if [ ! -d "$SOURCE_SKILLS" ]; then
  echo "Error: $SOURCE_SKILLS not found. Run this script from the project root." >&2
  exit 1
fi

CORE_COUNT="$(find "$SOURCE_SKILLS" -mindepth 2 -maxdepth 2 -name SKILL.md | wc -l | tr -d ' ')"
if [ "$CORE_COUNT" -eq 0 ]; then
  echo "Error: no skills found in $SOURCE_SKILLS" >&2
  exit 1
fi
echo "Core skills in this project: $CORE_COUNT"

TARGETS=(
  "$HOME/.copilot/skills"
  "$HOME/.cursor/skills"
  "$HOME/.gemini/config/skills"
  "$HOME/.agents/skills"
)
LABELS=("VS Code" "Cursor" "Antigravity" "Shared (.agents)")
TIMESTAMP="$(date +%Y%m%d-%H%M%S)-$$"

install_target() {
  local target="$1" label="$2"
  local parent backup preserved=""
  parent="$(dirname "$target")"
  backup="$target.backup-$TIMESTAMP"

  if [ "$DRY_RUN" -eq 1 ]; then
    echo "[dry-run] $label: would install $CORE_COUNT skills to $target (existing folder backed up to $backup)"
    return 0
  fi

  mkdir -p "$parent"

  # Preserve a pre-existing microsoft-foundry skill in the shared location.
  if [ "$target" = "$HOME/.agents/skills" ] && [ -d "$target/microsoft-foundry" ]; then
    preserved="$parent/microsoft-foundry.preserved-$TIMESTAMP"
    mv "$target/microsoft-foundry" "$preserved"
    echo "$label: preserved existing microsoft-foundry skill"
  fi

  if [ -e "$target" ]; then
    mv "$target" "$backup"
    echo "$label: backed up existing skills to $backup"
  fi

  mkdir -p "$target"
  # Copy skill folders only, plus the manifest. cp -R with a trailing /. is
  # portable across macOS and Linux.
  cp -R "$SOURCE_SKILLS"/. "$target"/

  if [ -n "$preserved" ]; then
    mv "$preserved" "$target/microsoft-foundry"
    echo "$label: restored microsoft-foundry skill"
  fi

  local installed
  installed="$(find "$target" -mindepth 2 -maxdepth 2 -name SKILL.md | wc -l | tr -d ' ')"
  echo "$label: installed to $target ($installed top-level skills)"
}

for i in "${!TARGETS[@]}"; do
  install_target "${TARGETS[$i]}" "${LABELS[$i]}"
done

if [ "$DRY_RUN" -eq 1 ]; then
  echo "Dry run complete. Nothing was changed."
else
  echo ""
  echo "Done. Restart VS Code, Cursor, and Antigravity, or reload their windows,"
  echo "so they rescan the skill folders."
  echo "Archived skills (421) stay in $SCRIPT_DIR/archive and are not loaded."
  echo "To use one in a project, copy its folder into that project's"
  echo ".agents/skills, .cursor/skills, or .github/skills directory."
fi
