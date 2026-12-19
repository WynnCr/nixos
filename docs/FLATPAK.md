# Flatpak apps

Installed by hand, not by Nix (updates come from Flathub, not from `rebuild`):

```sh
flatpak install flathub net.agalwood.Motrix            # download manager (nixpkgs is stuck on 1.8.19)
flatpak install flathub io.github.kolunmi.Bazaar       # app store for Flatpak
flatpak update                                         # update all Flatpak apps
```

Notes:
- Motrix's magnet handler and the niri shortcut (Mod+Shift+D) point at `net.agalwood.Motrix`.
- Flatpak apps are sandboxed: if Motrix cannot save to a folder, grant it with
  `flatpak override --user --filesystem=~/Downloads net.agalwood.Motrix`.
