# Appearance plumbing. Colors come from Dux Shell (matugen, generated from the wallpaper);
# this module only installs what Dux needs and sets the variables it looks for.
{ lib, pkgs, ... }:

{
  # GTK3 base theme that Dux's generated CSS overrides (doctor: "adw-gtk3 not installed").
  environment.systemPackages = [ pkgs.adw-gtk3 ];

  # Qt: qt6ct is the mode Dux supports that works with stock (cached) Qt. The `gtk3` mode
  # would need Qt built with GTK3, which nixpkgs does not do. qt.enable also exports the
  # Qt plugin/QML paths system-wide, so qt6ct's platform theme plugin is found.
  qt = {
    enable = true;
    platformTheme = "qt5ct"; # installs qt5ct and qt6ct
  };
  # qt5ct above exports QT_QPA_PLATFORMTHEME=qt5ct; Qt 6 apps need the qt6ct key.
  environment.variables.QT_QPA_PLATFORMTHEME = lib.mkForce "qt6ct";
}
