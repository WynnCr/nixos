# Virtual machines: vm-curator (TUI) on top of plain QEMU/KVM. No libvirt daemon.
# vm-curator keeps its VMs as launch.sh scripts in the library folder you pick on first run,
# so the VMs themselves are not part of this repo.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    vm-curator
    qemu # full build: GTK/SDL/SPICE displays, qemu-img, UEFI firmware (edk2) bundled
    virt-viewer # spice-app display and clipboard sharing
    swtpm # TPM 2.0, required for Windows 11 guests
    passt # `passt` network backend
    dnsmasq # DHCP for vm-curator's managed virtual networks (package only, no service)
  ];
}
