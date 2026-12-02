#!/bin/bash
# python: Python at the version you choose, through uv.
#
# Usage:     bash python.sh [version]   e.g. 3.12, 3.11.9 (default: uv's latest)
# Needs:     Homebrew (run dev-tools.sh first).
# Downloads: uv and one Python build, about 40 MB.
# sudo:      no.
# Each project then picks its own version: uv venv --python 3.11
set -euo pipefail

say() { printf '==> %s\n' "$*"; }
die() { printf 'python: %s\n' "$*" >&2; exit 1; }

[ -x /opt/homebrew/bin/brew ] || die "Homebrew is not installed: run dev-tools.sh first"
eval "$(/opt/homebrew/bin/brew shellenv)"

brew list uv >/dev/null 2>&1 || { say "Installing uv"; brew install uv; }

# uv puts python3.12 and the like in ~/.local/bin; new terminals find them.
line='export PATH="$HOME/.local/bin:$PATH"'
grep -qxF "$line" ~/.zprofile 2>/dev/null || printf '\n%s\n' "$line" >> ~/.zprofile
export PATH="$HOME/.local/bin:$PATH"

if [ $# -gt 0 ]; then
  say "Installing Python $1"
  uv python install "$1"
else
  say "Installing uv's latest Python"
  uv python install
fi

say "Done. Installed Pythons:"
uv python list --only-installed
if [ $# -gt 0 ]; then
  say "Open a new terminal to run python$1, or use uv run --python $1 python; in a project: uv venv --python $1"
else
  say "Use it with uv run python, or in a project: uv venv (python3 alone is still macOS's own)"
fi
