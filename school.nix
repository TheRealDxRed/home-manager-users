{ pkgs, ... }:
{
  imports = [
    ./common/bundle-gui.nix
    ./common/bundle-terminal.nix

    ./stylix/ayu-winter.nix
  ];

  home.homeDirectory = "/home/school";

  home.packages = with pkgs; [
    wireshark

    # these overrides are required for PT9 to work
    appimage-run.override
    {
      extraPkgs = pkgs: [
        pkgs.libpng
        pkgs.libxkbfile
        pkgs.libxcb
        pkgs.xcbutil
        pkgs.xcbutilkeysyms
        pkgs.xcbutilwm
        pkgs.xcbutilimage
        pkgs.xcbutilrenderutil
      ];

      extraBwrapArgs = [
        "--setenv"
        "QT_QPA_PLATFORM"
        "xcb"
      ];
    }
  ];

  # DO NOT CHANGE THIS VALUE!! NEVER!
  home.stateVersion = "26.11";
}
