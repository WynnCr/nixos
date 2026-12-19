# Compilers and build tools. Language servers, formatters and debuggers are in neovim.nix
# because syahi expects them on PATH; Phase 5 adds the remaining toolchains.
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    gcc # also builds tree-sitter parsers for syahi
    gnumake
    cmake
    ninja
    pkg-config
    go
    zig
    rustc
    cargo
  ];
}
