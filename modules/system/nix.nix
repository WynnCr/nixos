{ pkgs, username, ... }:

{
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    # cache.nixos.org stays; these are for Sonora and Luciole (see flake.nix).
    extra-substituters = [
      "https://sonora.cachix.org"
      "https://noctalia.cachix.org"
      "https://nix-cache.duxlabs.dev" # Dux Shell 2.2 (see flake.nix)
    ];
    extra-trusted-public-keys = [
      "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "dux-1:lrBykuzHKu9F6WsCbK83C9/uOrfqUY1kflRZtrUcMF0="
    ];

    accept-flake-config = true; # our own flake.nix lists the caches; saves the y/n prompt and the flag
    warn-dirty = false; # we edit the repo constantly; the warning is noise
    download-buffer-size = 268435456; # 256 MiB, stops "download buffer is full" stalls on big cache fetches
    connect-timeout = 5; # fail fast when a cache is unreachable instead of hanging
    log-lines = 30; # show more of a failed build's log
    # `fallback = true` is deliberately NOT set: it would silently compile locally when a
    # cache is missing, which is exactly what this config avoids.
  };

  # nh: nicer front-end for nixos-rebuild. Shows a build progress tree (nom) and a package
  # diff (nvd) after every rebuild. `programs.nh.clean` stays off: nix.gc below already
  # does the weekly cleanup and the two would conflict.
  programs.nh = {
    enable = true;
    flake = "/home/${username}/nixos";
  };
  environment.systemPackages = with pkgs; [
    nvd
    nix-output-monitor
  ];

  # Skips regenerating the man-page search cache on every rebuild (saves time on each switch).
  documentation.man.generateCaches = false;

  nix.optimise.automatic = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
  nixpkgs.config.allowUnfree = true;
}
