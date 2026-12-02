---
name: nvto-machine
description: Facts about the rented NVTO Mac this session runs on (account, network limits, what is erased and when, where secrets belong). Use before installing software, reaching other hosts, handling credentials, or planning long-running work on this machine.
---

# You are on a rented NVTO Mac

This machine is a macOS virtual machine on an Apple-silicon Mac that someone
else owns, rented whole to one renter through [NVTO](https://nvto.com). Work
with these facts in mind.

## The account

- You are logged in as `renter`, an administrator. `sudo` works without a
  password.
- Nothing is installed beyond macOS itself. `git` asks to install Apple's
  Command Line Tools the first time; the `dev-tools.sh` recipe installs them
  and Homebrew without a window. Xcode is not installed and needs the
  renter's own Apple Account in the remote desktop.

## It does not last

- When the lease ends, the machine is erased. Nothing on it is kept.
- The machine can also go offline if its owner's Mac or line does. Commit and
  push work to a remote often; do not leave the only copy here.
- Run long jobs inside `tmux` so they survive a dropped SSH connection.

## Secrets

- The owner can reach the hardware while the machine runs. Use short-lived,
  limited credentials (an API key with a spending cap, a token scoped to one
  repository) and expect the renter to revoke them after the lease.
- Keep files and keys that matter in `~/Private`, an encrypted disk image the
  renter's NVTO Connect unlocks. Do not store secrets in the macOS keychain:
  the machine logs in by itself, so the keychain opens by itself too.

## The network

- IPv4 only.
- Private and local addresses are unreachable: 10.0.0.0/8, 172.16.0.0/12,
  192.168.0.0/16, 100.64.0.0/10, 169.254.0.0/16, multicast and similar. This
  includes the owner's home network. Only the public internet works.
- Outgoing TCP to ports 25, 465 and 587 is blocked: do not send mail over
  SMTP; use an email provider's HTTPS API instead.
- The owner sets a bandwidth limit. Large downloads are slower than on a data
  centre machine; avoid fetching what you do not need.
- This is a work machine, not a VPN or proxy. Scanning, attacks, spam or
  relaying traffic for others get the machine cut off and the lease ended.
