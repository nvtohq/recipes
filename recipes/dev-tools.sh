#!/bin/bash
# dev-tools: Apple's Command Line Tools (git, clang, make, swift) and Homebrew.
#
# Usage:     bash dev-tools.sh
# Downloads: about 1 GB from Apple, then Homebrew from GitHub.
# Takes:     about 2 minutes on a fast line (measured on macOS 27.2.1); longer on a slow one.
# sudo:      yes (an NVTO renter's account has it without a password).
# Safe to run again: what is already installed is left alone.
set -euo pipefail

say() { printf '==> %s\n' "$*"; }
die() { printf 'dev-tools: %s\n' "$*" >&2; exit 1; }

clt_ok() { xcode-select -p >/dev/null 2>&1 && [ -x "$(xcode-select -p)/usr/bin/git" ]; }

if clt_ok; then
  say "Command Line Tools: already installed"
else
  # With this file present, softwareupdate lists the Command Line Tools
  # without a window asking first (the same thing xcode-select --install
  # does, minus the dialog).
  flag=/tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress
  touch "$flag"
  trap 'rm -f "$flag"' EXIT
  say "Command Line Tools: looking up the version for this macOS"
  label=$(softwareupdate -l 2>/dev/null | sed -n 's/^[[:space:]]*\* Label: \(Command Line Tools.*\)$/\1/p' | sort -V | tail -n 1)
  [ -n "$label" ] || die "softwareupdate offered no Command Line Tools; run xcode-select --install in the remote desktop instead"
  say "Installing $label (about 1 GB)"
  sudo softwareupdate -i "$label"
  rm -f "$flag"
  clt_ok || die "the Command Line Tools did not install"
fi

brew=/opt/homebrew/bin/brew
if [ -x "$brew" ]; then
  say "Homebrew: already installed"
else
  say "Homebrew: installing with its official installer"
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  [ -x "$brew" ] || die "Homebrew did not install"
fi

# New terminals find brew from here on.
line='eval "$(/opt/homebrew/bin/brew shellenv)"'
grep -qxF "$line" ~/.zprofile 2>/dev/null || printf '\n%s\n' "$line" >> ~/.zprofile

say "Done: $(git --version), $("$brew" --version | head -n 1)"
say "Open a new terminal, or run: $line"
