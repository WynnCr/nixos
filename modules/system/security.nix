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

  # A crashing VM writes its whole guest RAM as a core dump (a QEMU crash made 2-3 GB each).
  # Cap the total so crashes can never fill the disk; `coredumpctl` still works for the latest.
  systemd.coredump.settings.Coredump = {
    MaxUse = "1G";
    KeepFree = "5G";
    ProcessSizeMax = "512M";
    ExternalSizeMax = "512M";
  };
}
