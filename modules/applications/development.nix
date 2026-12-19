# Containers. Rootless Podman with a docker-compatible CLI, and Distrobox for
# throw-away distro shells (Arch, Fedora, ...) on top of it.
{ pkgs, ... }:

{
  virtualisation.podman = {
    enable = true;
    dockerCompat = true; # `docker` command runs podman
    defaultNetwork.settings.dns_enabled = true; # containers in one pod/network can resolve each other
  };

  environment.systemPackages = with pkgs; [
    distrobox
    podman-compose
  ];
}
