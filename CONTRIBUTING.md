# Contributing

Renters and owners are welcome to add recipes and skills, or to improve the ones here. Open a pull request; every
change is read by a maintainer before it is merged.

A recipe runs as an administrator whose `sudo` needs no password, on a machine that may hold someone's code and keys.
These rules keep that safe.

## Rules for a recipe

1. **One file, readable top to bottom.** A bash script in `recipes/`, starting with `#!/bin/bash` and
   `set -euo pipefail`.
2. **Say what it does in its header:** what it installs, its usage, what it needs, roughly what it downloads, and
   whether it uses `sudo`. See the existing recipes.
3. **Download only from the software's own publisher**, over HTTPS: Apple, Homebrew, a project's official
   installer or release page. No mirrors, URL shorteners or personal hosting. Do not download and run code other
   than the official installer of what the recipe says it installs.
4. **No secrets, telemetry or callbacks.** A recipe never sends anything about the machine or its user anywhere,
   and never asks for a credential except by leaving sign-in to the tool it installed.
5. **Safe to run again.** Check before installing; leave alone what is already there.
6. **Ask before overwriting** a user's file, or only write files that do not exist yet.
7. **Use `sudo` only where it is needed**, and say so in the header.
8. **Leave versions to the user.** Take a version as an argument where it matters; do not pin one silently.
9. **Nothing that turns the machine into a proxy, VPN, relay or mail server**, and nothing for scanning or load
   testing other people's systems. These break NVTO's rules and get the lease ended.

## Rules for a skill

A skill is a folder in `skills/` with a `SKILL.md`: front matter with `name` and `description`, then plain
instructions. State facts about NVTO machines only as NVTO documents them, and keep instructions to what an agent
can do inside the rented machine.

## Before you open a pull request

- Run `./check.sh`. It checks the syntax and headers of every recipe.
- Run your recipe on a real NVTO lease, from a fresh machine and a second time, and say in the pull request which
  macOS version you ran it on.
