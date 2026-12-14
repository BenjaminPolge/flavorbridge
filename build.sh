#!/usr/bin/env bash
# Builds flavorbridge.skill: a zip with the flavorbridge/ folder at its root,
# ready to upload in claude.ai (Settings > Capabilities > Skills).
set -euo pipefail

cd "$(dirname "$0")"
OUT="flavorbridge.skill"
SRC="skills"
NAME="flavorbridge"

[ -f "$SRC/$NAME/SKILL.md" ] || { echo "error: $SRC/$NAME/SKILL.md not found" >&2; exit 1; }

# Check the frontmatter has name and description.
head -n 5 "$SRC/$NAME/SKILL.md" | grep -q "^name: $NAME$" || { echo "error: frontmatter name missing" >&2; exit 1; }
grep -q "^description: " "$SRC/$NAME/SKILL.md" || { echo "error: frontmatter description missing" >&2; exit 1; }

rm -f "$OUT"
# -X drops macOS extra attributes; exclude system files.
(cd "$SRC" && zip -qrX "../$OUT" "$NAME" -x "*.DS_Store" "*/__MACOSX/*")

echo "Built $OUT:"
unzip -l "$OUT"
