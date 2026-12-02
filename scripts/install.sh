#!/usr/bin/env bash

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="${HOME}/.agents/skills"

mkdir -p "$SKILLS_DIR"

for skill in "${SOURCE_DIR}"/skills/*/; do
  SKILL_NAME="$(basename "$skill")"
  [ -f "$skill/SKILL.md" ] || continue
  ln -s "$skill" "${SKILLS_DIR}/${SKILL_NAME}" 2>/dev/null
  [[ "$?" -eq 0 ]] && echo "$SKILL_NAME installed!"
done

mkdir -p "$HOME/.local/bin"
ln -s "$SOURCE_DIR/scripts/run.sh" "$HOME/.local/bin/ccv" 2>/dev/null
[[ "$?" -eq 0 ]] && echo "cvv installed!"
