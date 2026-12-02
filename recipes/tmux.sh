#!/bin/bash
# tmux: keep long jobs (builds, coding agents) running after you disconnect.
#
# Usage:     bash tmux.sh
# Needs:     Homebrew (run dev-tools.sh first).
# Downloads: tmux, a few MB.
# sudo:      no.
# Writes ~/.tmux.conf only if you have none.
set -euo pipefail

say() { printf '==> %s\n' "$*"; }
die() { printf 'tmux: %s\n' "$*" >&2; exit 1; }

[ -x /opt/homebrew/bin/brew ] || die "Homebrew is not installed: run dev-tools.sh first"
eval "$(/opt/homebrew/bin/brew shellenv)"

brew list tmux >/dev/null 2>&1 || { say "Installing tmux"; brew install tmux; }

if [ ! -e ~/.tmux.conf ]; then
  cat > ~/.tmux.conf <<'EOF'
# Written by NVTO recipes (tmux.sh). Yours to change.
set -g mouse on
set -g history-limit 100000
set -g default-terminal "screen-256color"
EOF
  say "Wrote ~/.tmux.conf"
fi

cat <<'EOF'
==> Done. Over SSH:
      tmux new -s work        start a session and run your job in it
      Ctrl-b then d           leave it running and disconnect
      tmux attach -t work     come back to it later
    A session ends if the machine stops, and the machine is erased when
    the lease ends: push your work somewhere before then.
EOF
