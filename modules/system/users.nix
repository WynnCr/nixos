{ pkgs, username, ... }:

{
  # fish as the login shell. Enabling it system-wide adds it to /etc/shells and wires up
  # completions, so users.users.<name>.shell can point at it.
  programs.fish.enable = true;

  users.users.${username} = {
    isNormalUser = true;
    shell = pkgs.fish;
    description = "Amritanshu";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "audio"
      "kvm" # /dev/kvm access for QEMU
    ];
  };

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    TERMINAL = "ghostty";
    EDITOR = "nvim";
    VISUAL = "nvim";
  };
}
