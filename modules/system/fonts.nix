{ pkgs, ... }:

{
  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      maple-mono.NF # Maple Mono Nerd Font: terminals and editors
      inter # Dux Shell UI
      material-symbols # Dux Shell icons
      fira-code
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
    ];
    fontconfig.defaultFonts = {
      monospace = [ "Maple Mono NF" ];
      sansSerif = [ "Inter" ];
    };
  };
}
