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

if [ $# -gt 0 ]; then
  say "Installing Python $1"
  uv python install "$1"
else
  say "Installing uv's latest Python"
  uv python install
fi

say "Done. Installed Pythons:"
uv python list --only-installed
say "Use one with: uv run --python ${1:-3} python, or in a project: uv venv --python ${1:-3}"
