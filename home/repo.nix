# Where this repo lives on disk, and a helper that links a file from it into $HOME.
# Linked files are edited in place, so changes apply without a rebuild.
{ config, lib, ... }:

{
  options.odysseus.repoDir = lib.mkOption {
    type = lib.types.str;
    default = "${config.home.homeDirectory}/nixos";
    description = "Checkout of this flake. The live-edited dotfiles are symlinked from here.";
  };

  config.lib.odysseus.link =
    path: config.lib.file.mkOutOfStoreSymlink "${config.odysseus.repoDir}/${path}";
}
