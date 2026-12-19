# Portal backends.
#
# niri's NixOS module already defines xdg.portal.config.niri (default gnome;gtk, Secret via
# gnome-keyring, ...). We only override the FileChooser entry so Luciole serves Open/Save
# dialogs, with GTK as the fallback. Nautilus stays the file manager; it is no longer the
# portal file chooser. Screen sharing and screenshots keep going through xdg-desktop-portal-gnome.
{
  inputs,
  lib,
  pkgs,
  ...
}:

{
  imports = [ inputs.luciole.nixosModules.default ];

  # Luciole from its own flake (prebuilt on noctalia.cachix.org). Installing it through the
  # NixOS module, not Home Manager, is what the Luciole docs ask for.
  programs.luciole.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default # registers the portal backend
      pkgs.xdg-desktop-portal-gtk
    ];
    config.niri."org.freedesktop.impl.portal.FileChooser" = lib.mkForce [
      "luciole"
      "gtk"
    ];
  };
}
