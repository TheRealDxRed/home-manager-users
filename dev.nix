{ ... }:
{
  imports = [
    ./common/bundle-gui.nix
    ./common/bundle-terminal.nix

    ./common/discord.nix

    ./stylix/ayu-winter.nix
  ];

  home.homeDirectory = "/home/dev";

  # DO NOT CHANGE THIS VALUE!! NEVER!
  home.stateVersion = "26.11";
}
