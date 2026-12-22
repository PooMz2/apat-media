#!/bin/bash
# Install the apat-media skills for Claude Code, the same way pstack sits in ~/.claude/skills:
# each skill folder is linked to this clone, so `git pull` here updates them.
# usage: ./install.sh            (link)      ./install.sh --uninstall
set -eu
SRC="$(cd "$(dirname "$0")" && pwd)/skills"; DST="$HOME/.claude/skills"; mkdir -p "$DST"
for d in "$SRC"/*/; do
  n=$(basename "$d"); t="$DST/$n"
  if [ "${1:-}" = "--uninstall" ]; then [ -L "$t" ] && rm "$t" && echo "removed $n"; continue; fi
  if [ -e "$t" ] && [ ! -L "$t" ]; then echo "skip $n: $t exists and is not a link (move it away first)"; continue; fi
  ln -sfn "$d" "$t"; echo "linked $n"
done
[ "${1:-}" = "--uninstall" ] || echo "Done. Open a new Claude Code session and type /setup-apat-media"
