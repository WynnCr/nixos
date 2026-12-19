# Laptop power and firmware. Kept to what was already enabled; the thermal, lid and
# Wi-Fi work is Phase 7, where each change gets measured first.
{ ... }:

{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  services.libinput.enable = true;
  services.fwupd.enable = true;
}
