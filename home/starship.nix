{ config, ... }:

{
  programs.starship = {
    enable = true;
    enableFishIntegration = true;
    # No `settings` here on purpose: the prompt is dotfiles/starship.toml, linked live.
  };

  xdg.configFile."starship.toml".source = config.lib.odysseus.link "dotfiles/starship.toml";
}
