{ ... }:
{
  imports = [
    ./common/bundle-gui.nix
    ./common/bundle-terminal.nix

    ./stylix/ayu-winter.nix
  ];

  home.homeDirectory = "/home/admin";

  # DO NOT CHANGE THIS VALUE!! NEVER!
  home.stateVersion = "26.11";
}
