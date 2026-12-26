{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.ghostty = {
    enable = true;
    enableFishIntegration = true;
    clearDefaultKeybinds = true;

    settings = {
      command = "${config.programs.zellij.package}/bin/zellij";
      font-size = 11;
      font-feature =
        let
          mkFeatureSet = list: (lib.strings.join "," list);
        in
        mkFeatureSet [
          # "+aalt"
          "+calt"
          "+case"
          "+ccmp"
          "+cv01"
          "+cv02"
          "+cv03"
          "+cv04"
          "+cv05"
          "+cv06"
          "+cv07"
          # "+cv08"
          "+cv09"
          "+cv10"
          # "+cv11"
          # "+cv12"
          "+cv14"
          "+cv15"
          "+cv16"
          "+cv17"
          "+cv18"
          "+cv19"
          "+cv20"
          "+cv99"
          # "+frac"
          "+locl"
          # "+ordn"
          # "+sinf"
          # "+ss01"
          "+ss02"
          # "+ss19"
          "+ss20"
          # "+subs"
          # "+sups"
          "+zero"
          "+mark"
          "+mkmk"
        ];

      window-decoration = false;
      window-padding-x = 5;
      window-padding-y = 5;

      cursor-style = "bar";
      cursor-style-blink = false;
      confirm-close-surface = false;

      shell-integration-features = "cursor,sudo";

      keybind = [
        "ctrl+shift+equal=increase_font_size:1"
        "ctrl+equal=increase_font_size:1"
        "ctrl+minus=decrease_font_size:1"
        "ctrl+shift+c=copy_to_clipboard"
        "ctrl+shift+v=paste_from_clipboard"
      ];
    };
  };

  # `nemo` doesn't always use XDG defaults, so we have to set it this way, too
  xdg.terminal-exec = {
    enable = true;
    settings = {
      default = [
        "com.mitchellh.ghostty.desktop"
      ];
    };
  };

  home.packages = with pkgs; [
    nerd-fonts.caskaydia-cove
  ];
}
