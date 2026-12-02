#!/bin/bash
# node: Node.js at the version you choose, through fnm (Fast Node Manager).
#
# Usage:     bash node.sh [version]     e.g. 22, 20.11.1, lts (the default)
# Needs:     Homebrew (run dev-tools.sh first).
# Downloads: fnm and one Node.js build, about 50 MB.
# sudo:      no.
# Run it again with another version to add that one; the last one becomes
# the default. Switch in a shell with: fnm use 20
set -euo pipefail

say() { printf '==> %s\n' "$*"; }
die() { printf 'node: %s\n' "$*" >&2; exit 1; }

version=${1:-lts}
[ -x /opt/homebrew/bin/brew ] || die "Homebrew is not installed: run dev-tools.sh first"
eval "$(/opt/homebrew/bin/brew shellenv)"

brew list fnm >/dev/null 2>&1 || { say "Installing fnm"; brew install fnm; }

line='eval "$(fnm env --use-on-cd --shell zsh)"'
grep -qxF "$line" ~/.zshrc 2>/dev/null || printf '\n%s\n' "$line" >> ~/.zshrc
eval "$(fnm env --shell bash)"

if [ "$version" = lts ]; then
  say "Installing the latest LTS release of Node.js"
  fnm install --lts
  fnm default lts-latest
else
  say "Installing Node.js $version"
  fnm install "$version"
  fnm default "$version"
fi
fnm use default >/dev/null

say "Done: node $(node --version), npm $(npm --version)"
say "Open a new terminal to use it; fnm list shows what is installed."
