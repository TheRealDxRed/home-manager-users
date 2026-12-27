{ pkgs, ... }:
{
  imports = [
    ./bat.nix
    ./direnv.nix
    ./eza.nix
    ./fastfetch.nix
    ./fish.nix
    ./fzf.nix
    ./helix.nix
    ./pokeget.nix
    ./ripgrep.nix
    ./starship.nix
    ./yazi.nix
    ./zellij.nix
    ./git.nix
  ];

  home.packages = with pkgs; [
    fd
    jq
    gron
    watchexec
    tldr
    httpie
    parallel
    unzip
    p7zip
    tokei
    dust
    arp-scan
    dig
    cargo
    rustc
    rustfmt
    clippy
    gnumake
    uv
    stripe-cli
    file
    ffmpeg
    git
    gh
    lazygit

    poppler-utils
    ffmpegthumbnailer
    mediainfo
    imagemagick
    unar
    fontpreview
    hexyl
    miller
    glow
    # sherlock

    celluloid
  ];
}
