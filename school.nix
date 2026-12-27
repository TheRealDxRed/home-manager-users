{ ... }:
{
  imports = [
    ./common/bundle-gui.nix
    ./common/bundle-terminal.nix

    ./stylix/ayu-winter.nix
  ];

  home.homeDirectory = "/home/school";

  # DO NOT CHANGE THIS VALUE!! NEVER!
  home.stateVersion = "26.11";
}
