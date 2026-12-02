#!/bin/bash
# agent-context: tells coding agents what this rented machine is (the
# nvto-machine skill): its account, network limits, what is erased and when,
# and where secrets belong.
#
# Usage:     bash agent-context.sh
# Installs:  ~/.claude/skills/nvto-machine/SKILL.md for Claude Code, and the
#            same text in ~/.codex/AGENTS.md for Codex (between markers, so
#            running it again replaces it and leaves the rest of the file).
# Downloads: one small file from this repository (unless run from a clone).
# sudo:      no.
# NVTO_RECIPES_REF picks the branch or tag to fetch from (default: main).
set -euo pipefail

say() { printf '==> %s\n' "$*"; }
die() { printf 'agent-context: %s\n' "$*" >&2; exit 1; }

ref=${NVTO_RECIPES_REF:-main}
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd || true)
local_copy="$here/../skills/nvto-machine/SKILL.md"
skill=$(mktemp)
trap 'rm -f "$skill"' EXIT

if [ -n "$here" ] && [ -f "$local_copy" ]; then
  cp "$local_copy" "$skill"
else
  curl -fsSL "https://raw.githubusercontent.com/nvtohq/recipes/$ref/skills/nvto-machine/SKILL.md" -o "$skill" \
    || die "could not download the skill (ref $ref)"
fi
grep -q '^name: nvto-machine$' "$skill" || die "the downloaded file is not the nvto-machine skill"

mkdir -p ~/.claude/skills/nvto-machine
cp "$skill" ~/.claude/skills/nvto-machine/SKILL.md
say "Claude Code: ~/.claude/skills/nvto-machine/SKILL.md"

# Codex reads ~/.codex/AGENTS.md: the skill's text without its front matter.
begin='<!-- nvto-machine: begin -->'
end='<!-- nvto-machine: end -->'
mkdir -p ~/.codex
agents=~/.codex/AGENTS.md
touch "$agents"
body=$(awk 'n>=2 {print} /^---$/ {n++}' "$skill")
kept=$(awk -v b="$begin" -v e="$end" '$0==b {skip=1} !skip {print} $0==e {skip=0}' "$agents")
{
  [ -n "$kept" ] && printf '%s\n\n' "$kept"
  printf '%s\n%s\n%s\n' "$begin" "$body" "$end"
} > "$agents"
say "Codex: ~/.codex/AGENTS.md"
