{ inputs, pkgs, ... }:

{
  # Dux Shell (formerly DankMaterialShell). It runs as a systemd user service
  # on graphical-session.target and ships its own polkit agent, notifications,
  # lock screen, launcher, clipboard history, etc.
  programs.dux-shell = {
    enable = true;
    # 2.2.x from upstream's flake, same layout as the nixpkgs package (wrapper + dms.service).
    package = inputs.dux-shell.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };

  # Polkit daemon only. The agent itself is Dux Shell's built-in one,
  # so do not also autostart hyprpolkitagent / polkit-gnome / polkit-kde.
  security.polkit.enable = true;
}
