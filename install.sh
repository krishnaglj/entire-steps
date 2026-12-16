#!/usr/bin/env bash
# Install every skill in this repo into ~/.claude/skills (flattened, as Claude Code expects).
# Usage: bash install.sh          (copy)
#        bash install.sh --update (re-copy over existing)
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.claude/skills"
mkdir -p "$DEST"
n=0
for cat in "$REPO"/skills/*/; do
  for skill in "$cat"*/; do
    name="$(basename "$skill")"
    if [ -d "$DEST/$name" ] && [ "${1:-}" != "--update" ]; then
      echo "skip (exists, use --update to overwrite): $name"
      continue
    fi
    rm -rf "${DEST:?}/$name"
    cp -R "${skill%/}" "$DEST/$name"
    n=$((n+1))
  done
done
echo "Installed/updated $n skills into $DEST"
echo "Restart Claude Code (or start a new session) to load them."