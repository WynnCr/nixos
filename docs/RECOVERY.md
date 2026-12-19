# Recovery

Boot menu keeps the last 10 generations (`hosts/odysseus/boot.nix`). Nothing here runs updates for you.

| Situation | Do this |
|---|---|
| Last switch works but is wrong | `rollback` (alias for `sudo nixos-rebuild switch --rollback`) |
| Desktop or greeter will not start | At the boot menu pick the previous generation. On the login screen press Ctrl+Alt+F3 for a TTY |
| Want to try a change without making it the boot default | `rebuild-test` (`nh os test`; activates now, reverts on reboot) |
| Greeter broken and no TTY login works | Boot menu, previous generation, then `journalctl -b -u greetd` |
| Reinstall | Install NixOS, `git clone` this repo to `~/nixos`, keep the new machine's `hardware-configuration.nix` (`nixos-generate-config --show-hardware-config > hosts/odysseus/hardware-configuration.nix`), then `rebuild` |

Secrets (SSH keys, tokens) are never in this repo. Back them up separately.
