{ ... }:

{
  # NixOS enables this by default; stated explicitly so it never depends on a default.
  networking.firewall.enable = true;

  # The SSH agent is gcr-ssh-agent, enabled by programs.niri and backed by GNOME Keyring.
  # NixOS allows only one agent, so programs.ssh.startAgent must stay off. Keys are added on
  # first use; private keys stay in ~/.ssh, never in the Nix store.
  programs.ssh.extraConfig = ''
    AddKeysToAgent yes
  '';
}
