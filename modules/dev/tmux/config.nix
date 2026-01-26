{ self, ... }:

{
  flake.modules.homeManager.dev =
    { config, ... }:
    {
      xdg.configFile.tmux = {
        recursive = true;
        source = config.lib.file.mkOutOfStoreSymlink "${self}/config/tmux";
      };
    };
}
