{ pkgs, inputs, ... }:

{
  imports = [ inputs.blip.nixosModules.default ];

  programs.blip.enable = true; # file sharing
  programs.firefox.enable = true;
  programs.appimage.enable = true;

  # Running generic Linux binaries (Mason LSPs, AppImages, cargo tools).
  programs.nix-ld.enable = true;

  # Only what must exist system-wide. Everything else is in home/.
  environment.systemPackages = with pkgs; [
    git
    curl
    wget
    unzip
    pciutils
    usbutils
    gearlever
    fuse
    fuse3
    appimage-run
    vm-curator
    virt-viewer
    qemu
  ];
}
