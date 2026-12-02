#!/bin/bash
# coding-agents: Claude Code and/or OpenAI's Codex CLI, through Homebrew.
#
# Usage:     bash coding-agents.sh [claude] [codex]    (no argument: both)
# Needs:     Homebrew (run dev-tools.sh first).
# Downloads: each agent's own signed build from Homebrew, about 100 MB each.
# sudo:      no.
# Signing in is yours to do: run claude or codex and follow its prompts.
set -euo pipefail

say() { printf '==> %s\n' "$*"; }
die() { printf 'coding-agents: %s\n' "$*" >&2; exit 1; }

[ -x /opt/homebrew/bin/brew ] || die "Homebrew is not installed: run dev-tools.sh first"
eval "$(/opt/homebrew/bin/brew shellenv)"

agents=("$@")
[ ${#agents[@]} -gt 0 ] || agents=(claude codex)

for agent in "${agents[@]}"; do
  case "$agent" in
    claude) cask=claude-code ;;
    codex)  cask=codex ;;
    *) die "unknown agent '$agent': choose claude, codex or both" ;;
  esac
  if brew list --cask "$cask" >/dev/null 2>&1; then
    say "$agent: already installed"
  else
    say "Installing $agent (Homebrew cask $cask)"
    brew install --cask "$cask"
  fi
done

cat <<'EOF'
==> Done. Run claude or codex in a project folder and sign in when asked.

    This Mac belongs to someone else, and its owner can reach the hardware
    while it runs. Prefer a short-lived API key with a spending limit over
    your main account, keep it in an environment variable or ~/Private, not
    in the keychain, and revoke it when the lease ends.

    For long runs, start the agent inside tmux (tmux.sh) so it carries on
    after you disconnect. agent-context.sh tells the agent about this machine.
EOF
