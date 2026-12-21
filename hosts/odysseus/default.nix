# Odysseus: Dell Inspiron 15 3520 (i5-1235U, Iris Xe). Host-specific glue only;
# everything reusable lives in ../../modules.
{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ./networking.nix
    ./graphics.nix

    ../../modules/system/nix.nix
    ../../modules/system/locale.nix
    ../../modules/system/users.nix
    ../../modules/system/fonts.nix
    ../../modules/system/laptop.nix
    ../../modules/system/security.nix
    ../../modules/system/flatpak.nix

    ../../modules/desktop/niri.nix
    ../../modules/desktop/dux.nix
    ../../modules/desktop/dux-greeter.nix
    ../../modules/desktop/portals.nix
    ../../modules/desktop/audio.nix
    ../../modules/desktop/services.nix
    ../../modules/desktop/theming.nix

    ../../modules/applications/utilities.nix
    ../../modules/applications/development.nix
    ../../modules/applications/virtualization.nix
    ../../modules/applications/android.nix
  ];

  # Never change this after install; it is not the release you run.
  system.stateVersion = "26.11";
}
