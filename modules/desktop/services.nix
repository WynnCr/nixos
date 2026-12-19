{ ... }:

{
  programs.dconf.enable = true;
  services.gvfs.enable = true; # trash, mtp, smb in Nautilus and Luciole
  services.udisks2.enable = true;
  services.tumbler.enable = true;
  services.printing.enable = true;

  # GPU Screen Recorder (hardware-encoded capture). The module installs it and adds the
  # capability wrapper it needs for KMS capture on Wayland.
  programs.gpu-screen-recorder.enable = true;
}
