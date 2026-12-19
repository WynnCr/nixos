# Backup

What is where, and what is NOT in git.

| Thing | Where it lives | Backup |
|---|---|---|
| System and user config | this repo (`~/nixos`) | Push to a **private** GitHub repo. This is the whole machine: a reinstall is clone + `rebuild`. |
| Neovim (syahi), niri, ghostty, zed, starship | `dotfiles/` in this repo | Same repo |
| SSH keys, `gh` token, GPG keys | `~/.ssh`, keyring | Never in git. Copy to an encrypted drive or password manager. |
| Browser profile, passwords, Sonora library | `~/.config`, `~/.local/share` | Helium sync or export; copy `~/Music` and `~/Documents` to an external drive. |
| Wallpapers | `assets/wallpapers` | Same repo (large files: consider keeping only a few) |

Checks before relying on it:
- `git status` is clean and the latest commit is pushed.
- The repo is private on GitHub.
- `git log -1` and `ls ~/.ssh` are both reachable from a second device.
