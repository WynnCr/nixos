{ pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver # VA-API on Iris Xe
      vpl-gpu-rt
    ];
  };
  hardware.enableRedistributableFirmware = true;
}
