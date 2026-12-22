#!/bin/bash
# Install the apat-media skills, the same way pstack sits in ~/.claude/skills: each skill folder is linked to this
# clone, so `git pull` here updates them.
# usage: ./install.sh [--codex] [--cursor] [--uninstall]
#   no flag   Claude Code  (~/.claude/skills)
#   --codex   also Codex   (~/.codex/skills; call a skill as $apat-media-factory)
#   --cursor  also Cursor  (~/.cursor/skills)
set -eu
SRC="$(cd "$(dirname "$0")" && pwd)/skills"; UN=0; DSTS=("$HOME/.claude/skills")
for a in "$@"; do case "$a" in
  --uninstall) UN=1;; --codex) DSTS+=("$HOME/.codex/skills");; --cursor) DSTS+=("$HOME/.cursor/skills");;
  *) echo "unknown option $a"; exit 2;; esac; done
for DST in "${DSTS[@]}"; do
  mkdir -p "$DST"; echo "== $DST"
  for d in "$SRC"/*/; do
    n=$(basename "$d"); t="$DST/$n"
    if [ $UN = 1 ]; then [ -L "$t" ] && rm "$t" && echo "removed $n"; continue; fi
    if [ -e "$t" ] && [ ! -L "$t" ]; then echo "skip $n: $t exists and is not a link (move it away first)"; continue; fi
    ln -sfn "$d" "$t"; echo "linked $n"
  done
done
[ $UN = 1 ] || echo "Done. Open a new session and run /setup-apat-media (in Codex: \$setup-apat-media)"
