# Droidloom: Android apps in native Wayland windows, running on the host kernel (no VM).
# The packages are the project's prebuilt releases, linked to Nix's libraries; nothing
# compiles. Update by hand: `nix flake update droidloom`, then `rebuild`. A new version runs
# from the next Droidloom start.
#
# First use, from a terminal inside the niri session, as your normal user (never sudo):
#   droidloomctl start     # asks for administrator approval once, then boots Android
#
# Google apps must be present BEFORE Android first starts. If Android has already started
# without them, see "Google apps" in the Droidloom docs: stop, move the data directory
# aside, then start again. Android data lives in /var/lib/droidloom (counts toward disk).
{ inputs, ... }:

{
  imports = [ inputs.droidloom.nixosModules.default ];

  programs.droidloom = {
    enable = true;
    gapps = true; # Play Store and Play services, ~500 MiB download
  };
}
