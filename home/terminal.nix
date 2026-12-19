{ config, pkgs, ... }:

{
  programs.ghostty = {
    enable = true;
    package = pkgs.ghostty;
    enableFishIntegration = true;
    # No `settings` here on purpose: the config is dotfiles/ghostty/config, linked live.
  };

  xdg.configFile."ghostty/config".source = config.lib.odysseus.link "dotfiles/ghostty/config";
}
