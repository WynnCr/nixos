{
  description = "Odysseus: NixOS 26.11 workstation, niri + Dux Shell + Dux Greeter";

  # Sonora and Luciole download from these Cachix caches instead of compiling Rust + GPUI.
  # First build:  sudo nixos-rebuild switch --flake ~/nixos#odysseus --accept-flake-config
  nixConfig = {
    extra-substituters = [
      "https://sonora.cachix.org"
      "https://noctalia.cachix.org"
      "https://nix-cache.duxlabs.dev"
    ];
    extra-trusted-public-keys = [
      "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "dux-1:lrBykuzHKu9F6WsCbK83C9/uOrfqUY1kflRZtrUcMF0="
    ];
  };

  inputs = {
    # Stable release. Home Manager must use the matching release branch.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    # Prebuilt upstream tarball (imputnet/helium-linux), only patched with patchelf.
    helium = {
      url = "github:amaanq/helium-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Deliberately NOT following our nixpkgs: the Cachix builds are keyed to Sonora's own
    # lockfile, and following ours would change the store path and force a compile.
    sonora.url = "github:sonorahq/sonora/stable";

    # The `cachix` branch always points at the latest commit CI has cached. Also not
    # following our nixpkgs, for the same reason as Sonora.
    luciole.url = "github:noctalia-dev/luciole/cachix";

    blip.url = "github:blip-net/nix";

    # Android apps in native Wayland windows. Its NixOS module repackages the project's
    # released x86_64 packages (patchelf only, no compile). The module builds against OUR
    # nixpkgs through `pkgs`, so its own nixpkgs input is only used for its packages output
    # and can safely follow ours. Pinned to the `nixos` branch the project documents.
    droidloom = {
      url = "github:denialwm/droidloom/nixos";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Ardia browser: the flake repackages the official Linux tarball (no source build). Not
    # following our nixpkgs: the package is written against nixos-unstable's attribute names,
    # and its dependencies are all in cache.nixos.org either way. Only the final patchelf step
    # runs locally (seconds). Stable channel only; the nightly shares the same profile, so try
    # it by hand with `nix run github:ardia-browser/ardia#nightly` (quit Ardia first).
    ardia.url = "github:ardia-browser/ardia";

    # Dux Shell 2.2.x from upstream (nixpkgs 26.11 still has 2.1.2). Deliberately NOT following
    # our nixpkgs: nix-cache.duxlabs.dev only has builds for the flake's own nixpkgs, so
    # following 26.11 would compile dux-qt-runtime locally. Remove this input and the package
    # override in modules/desktop/dux.nix once nixpkgs catches up.
    dux-shell.url = "github:duxlabs-dev/dux-shell/v2.2.1";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      # The one place the user name lives. Home directory is derived from it.
      username = "amrit";
    in
    {
      nixosConfigurations.odysseus = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs username; };
        modules = [
          ./hosts/odysseus
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "bak";
              extraSpecialArgs = { inherit inputs username; };
              users.${username} = import ./home;
            };
          }
        ];
      };

      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt;
    };
}
