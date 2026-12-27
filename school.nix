{ lib, pkgs, ... }:
{
  imports = [
    ./common/bundle-gui.nix
    ./common/bundle-terminal.nix

    ./stylix/ayu-winter.nix
  ];

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "vmware-workstation"
    ];

  home.packages = with pkgs; [
    vmware-workstation
  ];

  home.homeDirectory = "/home/school";

  # DO NOT CHANGE THIS VALUE!! NEVER!
  home.stateVersion = "26.11";
}
