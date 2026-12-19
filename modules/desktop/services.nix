{ ... }:

{
  programs.dconf.enable = true;
  services.gvfs.enable = true; # trash, mtp, smb in Nautilus and Luciole
  services.udisks2.enable = true;
  services.tumbler.enable = true;
  services.printing.enable = true;
}
