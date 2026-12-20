{ pkgs, inputs, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
in
{
  home.packages =
    [
      # ── Your apps (all prebuilt: Helium tarball, Sonora from Cachix; Motrix is a Flatpak, see docs/FLATPAK.md) ──
      inputs.helium.packages.${system}.helium
      inputs.sonora.packages.${system}.default
      inputs.ardia.packages.${system}.default # secondary browser, Helium stays the default
    ]
    ++ (with pkgs; [
      nautilus

      # ── Needed by niri / Dux Shell ──
      xwayland-satellite # X11 apps under niri
      wl-clipboard
      brightnessctl
      playerctl
      adwaita-icon-theme
      gnome-themes-extra

      # ── Everyday apps ──
      loupe # images
      sioyek # PDFs
      kooha # screen recording
      impression # bootable USB creation
      cine # default video player (mpv-based, GTK4)
      mpv # CLI, for scripts and `mpv url`
      file-roller
      seahorse
      gnome-disk-utility # disks, partitions, SMART, benchmarks (udisks2 is already enabled)

      # ── Terminal tools ──
      btop
      fastfetch
      ripgrep
      fd
      jq
      p7zip
      lazygit
      gh

      # ── Capture and media tools ──
      wf-recorder # simple wlroots-style screen recording from the CLI
      ffmpeg
      imagemagick
      img2pdf
      tesseract # OCR
      zbar # QR / barcode reader (zbarimg)
    ]);
}
