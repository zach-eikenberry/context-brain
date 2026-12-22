#!/usr/bin/env bash
# Run once per Mac, after cloning this repo. Makes ROUTER.md load in every Claude Code
# session on this machine by adding one import line to ~/.claude/CLAUDE.md.
# Safe to re-run: it adds the line only if it is missing and never removes anything.
#
# Usage:   bash ~/context-brain/bin/setup-machine.sh
# Verify:  start `claude` in any project subfolder, run `/context all`, and confirm
#          ROUTER.md is listed under Memory files. Then ask: "What is the probe word?"
#          The answer is under "Probe" at the end of ROUTER.md.
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
router="$repo/ROUTER.md"
[ -f "$router" ] || { echo "FAILED: $router not found"; exit 1; }

case "$repo" in
  "$HOME"/*) import="@~/${repo#"$HOME"/}/ROUTER.md" ;;
  *)         import="@$router" ;;
esac

mkdir -p "$HOME/.claude"
target="$HOME/.claude/CLAUDE.md"
touch "$target"

if grep -qxF "$import" "$target"; then
  echo "OK: already present in $target: $import"
else
  printf '\n%s\n' "$import" >> "$target"
  echo "ADDED to $target: $import"
fi
echo "Now verify with /context all in a session started in a subfolder."
