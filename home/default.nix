{ username, ... }:

{
  imports = [
    ./repo.nix
    ./applications.nix
    ./desktop.nix
    ./theme.nix
    ./terminal.nix
    ./neovim.nix
    ./zed.nix
    ./zen.nix
    ./development.nix
    ./shell.nix
    ./starship.nix
    ./xdg.nix
  ];

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "26.11";
  };

  programs.home-manager.enable = true;
}
