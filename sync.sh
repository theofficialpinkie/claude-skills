#!/usr/bin/env bash
# Copies the skills listed in skills.txt from Claude's synced skills into ./skills,
# then commits and pushes if anything changed.
set -euo pipefail
cd "$(dirname "$0")"

SRC=$(ls -d ~/.claude/skills/synced/*/ | grep -v '/\.bucket' | head -1)
[ -f "$SRC/manifest.json" ] || { echo "No synced skills found"; exit 1; }

while read -r n; do
  [ -z "$n" ] && continue
  [ -d "$SRC/$n" ] || { echo "Skill not found: $n"; continue; }
  rm -rf "skills/$n" && mkdir -p skills && cp -r "$SRC/$n" "skills/$n"
done < skills.txt

git add -A
if git diff --cached --quiet; then echo "No skill changes."; exit 0; fi
CHANGED=$(git diff --cached --name-only | grep '^skills/' | cut -d/ -f2 | sort -u | tr '\n' ' ')
git commit -q -m "Sync skills: ${CHANGED}"
git -c push.negotiate=true push -q origin HEAD
echo "Pushed changes to: ${CHANGED}"
