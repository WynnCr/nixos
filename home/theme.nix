# Dark by default; fonts and base GTK theme. Deliberately NOT using Home Manager's `gtk`
# module: it writes read-only gtk-3.0/gtk-4.0 files, and Dux Shell needs to write its own
# colors there. dconf is what libadwaita, GTK3 and the portal read.
{ ... }:

{
  # Wallpapers live in the repo (assets/wallpapers) and appear in ~/Pictures/Wallpapers,
  # where Dux's wallpaper browser (Mod+Y) finds them.
  home.file."Pictures/Wallpapers" = {
    source = ../assets/wallpapers;
    recursive = true;
  };

  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    gtk-theme = "adw-gtk3-dark";
    icon-theme = "Adwaita";
    font-name = "Inter 11";
    monospace-font-name = "Maple Mono NF 11";
  };
}
