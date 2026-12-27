{ lib, ... }:
{
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "discord"
      "discord-unwrapped"
    ];

  programs.discord = {
    enable = true;
    settings.SKIP_HOST_UPDATE = false;
  };
}
