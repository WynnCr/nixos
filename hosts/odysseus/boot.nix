{ ... }:

{
  boot.loader.systemd-boot = {
    enable = true;
    # Generations kept in the boot menu. Rollback relies on these, see docs/RECOVERY.md.
    configurationLimit = 10;
  };
  boot.loader.efi.canTouchEfiVariables = true;
}
