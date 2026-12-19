# Flatpak with the Flathub remote. Apps are installed by hand (see docs/FLATPAK.md), so
# nothing downloads at boot. Portals (xdg.portal) are already enabled in desktop/portals.nix,
# which Flatpak apps need for file pickers and screen sharing.
{ pkgs, ... }:

{
  services.flatpak.enable = true;

  # Add the Flathub remote once. Harmless if it already exists; if the network is down at boot
  # the unit fails quietly and runs again next boot.
  systemd.services.flatpak-flathub-remote = {
    description = "Add the Flathub Flatpak remote";
    wantedBy = [ "multi-user.target" ];
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];
    path = [ pkgs.flatpak ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      flatpak remote-add --system --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    '';
  };
}
