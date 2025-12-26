{ config, ... }:

{
  programs.home-manager.enable = true;

  xdg = {
    userDirs = {
      enable = true;

      extraConfig = {
        XDG_REPOS_DIR = "${config.home.homeDirectory}/Repos";
      };
    };
  };

  home.stateVersion = "22.05";
}
