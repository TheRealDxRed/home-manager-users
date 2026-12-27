{ lib, ... }:
{
  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      user.name = lib.mkDefault "TheRealDxRed";
      user.email = lib.mkDefault "8183657+TheRealDxRed@users.noreply.github.com";
    };
  };

  programs.gh = {
    enable = true;
    gitCredentialHelper = {
      enable = true;
    };
  };

  programs.lazygit = {
    enable = true;
    enableFishIntegration = true;
  };
}
