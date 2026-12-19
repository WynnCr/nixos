# Laptop power, firmware and storage. Thermal and Wi-Fi tuning is deliberately absent: it is
# added only after measuring on the machine.
{ pkgs, ... }:

{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  services.libinput.enable = true;
  services.fwupd.enable = true;

  # Weekly TRIM for the NVMe (root is XFS).
  services.fstrim.enable = true;

  # Compressed swap in RAM. The install has no swap device; this gives 16 GB of RAM a safety
  # margin during big builds and many browser tabs, without touching the SSD. Not hibernation.
  zramSwap.enable = true;

  # SSD health: run `sudo smartctl -a /dev/nvme0` on demand. No smartd daemon on purpose.
  environment.systemPackages = [ pkgs.smartmontools ];
}
