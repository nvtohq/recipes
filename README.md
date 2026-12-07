# NVTO recipes

Scripts and agent skills for setting up a Mac rented through [NVTO](https://nvto.com). A leased machine starts with
nothing but macOS; these get it ready for work in a few commands, with the versions you choose.

Every recipe runs inside your own rented machine, as your account, only when you run it. Nothing here is installed
by the machine's owner or by NVTO, and nothing here reaches the owner's Mac.

A step-by-step guide, with how long each recipe takes: [English](https://nvto.com/docs/renters/setup) · [简体中文](https://nvto.com/zh/docs/renters/setup) · [日本語](https://nvto.com/ja/docs/renters/setup) · [한국어](https://nvto.com/ko/docs/renters/setup) · [Español](https://nvto.com/es/docs/renters/setup) · [Deutsch](https://nvto.com/de/docs/renters/setup) · [Français](https://nvto.com/fr/docs/renters/setup) · [Português](https://nvto.com/pt/docs/renters/setup)

**Status:** each recipe was run twice, from a fresh machine, on an NVTO lease with macOS 27.2.1 (December 2026). If
one fails for you, please open an issue with its output and the machine's macOS version.

## Recipes

| Recipe | What it does | Needs |
|---|---|---|
| [`dev-tools.sh`](recipes/dev-tools.sh) | Apple's Command Line Tools (git, clang, make, swift) and Homebrew. About 1 GB from Apple. | — |
| [`node.sh`](recipes/node.sh) `[version]` | Node.js at the version you choose (default: latest LTS), through fnm. | dev-tools |
| [`python.sh`](recipes/python.sh) `[version]` | Python at the version you choose, through uv. | dev-tools |
| [`tmux.sh`](recipes/tmux.sh) | tmux, so builds and agents keep running after you disconnect. | dev-tools |
| [`coding-agents.sh`](recipes/coding-agents.sh) `[claude] [codex]` | Claude Code and/or OpenAI's Codex CLI. You sign in yourself. | dev-tools |
| [`agent-context.sh`](recipes/agent-context.sh) | Installs the [`nvto-machine`](skills/nvto-machine/SKILL.md) skill, which tells Claude Code and Codex what this machine is: its network limits, that it is erased when the lease ends, and where secrets belong. | — |

Nothing else is preinstalled, so each language is at the version your project needs. For other tools,
`brew install` them once `dev-tools.sh` has run.

## Use

Connect to your lease over SSH (`nvto-connect open <lease-id>`, then `ssh nvto-<first 8 characters>`), or open
Terminal in its remote desktop. Then download a recipe, read it, and run it:

```sh
curl -fsSLO https://raw.githubusercontent.com/nvtohq/recipes/main/recipes/dev-tools.sh
less dev-tools.sh
bash dev-tools.sh
```

A typical machine for a coding agent:

```sh
for r in dev-tools node tmux coding-agents agent-context; do
  curl -fsSLO https://raw.githubusercontent.com/nvtohq/recipes/main/recipes/$r.sh
done
bash dev-tools.sh && bash node.sh 22 && bash tmux.sh && bash coding-agents.sh claude && bash agent-context.sh
```

To use a fixed version of the recipes instead of the latest, put a tag or commit in place of `main`.

Downloads go through the node's own line, which its owner limits, so they can be slower than in a data centre.
`dev-tools.sh` is the large one: it took under 2 minutes on a fast line. The others take seconds.

## Keep in mind

- The machine is **erased when the lease ends**. Push your work somewhere before then.
- Its owner can reach the hardware while it runs. Use short-lived, limited credentials, keep what matters in
  `~/Private` (an encrypted disk image NVTO Connect unlocks), and not in the macOS keychain.
- Your account has `sudo` without a password. A recipe can do anything your account can, so read one before you
  run it, here or from anyone else.

## Contributing

Recipes and skills from renters and owners are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) first: every
change is reviewed by hand before it is merged, and a few rules keep recipes safe to run.

## License

[MIT](LICENSE). Copy and change the recipes freely.
