# Toolchains and developer utilities. Language servers, formatters and debuggers that syahi
# expects on PATH are in neovim.nix. Per-project dependencies belong in `nix develop` /
# direnv dev shells, not here.
#
# C/C++: GCC is the global compiler. clang is deliberately not installed globally because it
# and gcc both provide `cc`/`c++` and would collide in the profile; use a dev shell with
# `clang` when a project needs it. clangd/clang-format come from clang-tools (neovim.nix).
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # ── Compilers and build systems ──
    gcc # also builds tree-sitter parsers for syahi
    gnumake
    cmake
    ninja
    meson
    pkg-config
    llvm # llvm-* tools
    lldb

    # ── Languages ──
    go
    zig
    rustc
    cargo
    python3
    uv # project and venv manager for Python
    lua

    # ── Debugging and profiling ──
    valgrind
    strace

    # ── Data and API tools ──
    sqlite
    postgresql # psql and friends (client use)
    httpie
    yq-go
    just

    # ── Network tools ──
    nmap
    mtr
    dnsutils # dig, nslookup

    # ── Everyday CLI ──
    tree
    file
    zip
    aria2
  ];
}
