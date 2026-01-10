{
  flake.modules.homeManager.dev =
    { config, ... }:
    {
      xdg = {
        userDirs = {
          enable = true;

          extraConfig = {
            XDG_REPOS_DIR = "${config.home.homeDirectory}/Development/repository";
          };
        };
      };
    };
}
