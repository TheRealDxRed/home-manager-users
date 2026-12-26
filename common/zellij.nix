{ ... }:
{
  programs.zellij = {
    enable = true;

    settings = {
      default_shell = "fish";
      pane_frames = false;
      simplified_ui = true;
      default_layout = "compact";
      show_startup_tips = false;
      show_setup_screen = false;

      keybinds.unbind = [ "Ctrl h" ];
    };
  };
}
