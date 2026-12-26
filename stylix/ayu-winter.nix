{
  pkgs,
  ...
}:
let
  tintedSchemes = pkgs.fetchFromGitHub {
    owner = "tinted-theming";
    repo = "schemes";
    rev = "6d6a0d580b6c73435f15ac36ec114cfa10afbda7";
    hash = "sha256-1LVaQjjj3Jh+WZQJl0ii7swtOq7XxIbwty8m8eSZHR8=";
  };
in
{
  stylix = {
    enable = true;
    autoEnable = true;
    image = ./winter.png;
    polarity = "dark";
    base16Scheme = "${tintedSchemes}/base16/ayu-dark.yaml";

    # disables a PITA warning about version mismatches
    # there is literally no real fix for this right now
    # so get fucked, i guess...
    enableReleaseChecks = false;

    fonts = {
      sansSerif = {
        package = pkgs.inter;
        name = "Inter";
      };
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      sizes = {
        applications = 10;
        desktop = 10;
        popups = 16;
        terminal = 11;
      };
    };

    cursor = {
      package = pkgs.phinger-cursors;
      name = "phinger-cursors-light";
      size = 32;
    };

    opacity = {
      terminal = 0.95;
      applications = 1.0;
    };
  };
}
