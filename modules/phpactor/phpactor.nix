{ self, ... }:

{
  flake.homeModules.base =
    { config, ... }:
    {
      xdg.configFile.phpactor = {
        recursive = true;
        source = config.lib.file.mkOutOfStoreSymlink "${self}/config/phpactor";
      };
    };
}
