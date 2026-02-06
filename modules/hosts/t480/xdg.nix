{
  flake.homeModules.dev =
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
