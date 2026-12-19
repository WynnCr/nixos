{ username, ... }:

{
  # Dux Greeter (formerly DankGreeter) on greetd, running inside niri.
  services.displayManager.dux-greeter = {
    enable = true;
    compositor.name = "niri";
    configHome = "/home/${username}"; # greeter picks up your wallpaper and theme
  };

  # Unlock GNOME Keyring (Secret Service, enabled by programs.niri) with the login password.
  # greetd authenticates the user through the "greetd" PAM service.
  security.pam.services.greetd.enableGnomeKeyring = true;
}
