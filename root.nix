{ lib, ... }:
{
  imports = [
    ./common/bundle-gui.nix
    ./common/bundle-terminal.nix

    ./stylix/ayu-winter.nix
  ];

  programs.starship.settings.character = {
    success_symbol = lib.mkForce "[#](bold green)";
    error_symbol = lib.mkForce "[#](bold red)";
  };

  home.homeDirectory = "/root";

  # DO NOT CHANGE THIS VALUE!! NEVER!
  home.stateVersion = "26.11";
}
