{ ... }:
{
  imports = [
    ./common/bundle-gui.nix
    ./common/bundle-terminal.nix
  ];

  programs.starship.settings.character = {
    success_symbol = "[#](bold green)";
    error_symbol = "[#](bold red)";
  };

  # DO NOT CHANGE THIS VALUE!! NEVER!
  home.stateVersion = "26.11";
}
