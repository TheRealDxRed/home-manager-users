{ ... }:
{
  imports = [
    ./common/bundle-gui.nix
    ./common/bundle-terminal.nix
  ];
  
  # DO NOT CHANGE THIS VALUE!! NEVER!
  home.stateVersion = "26.11";
}
