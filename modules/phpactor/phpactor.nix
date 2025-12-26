{ inputs, ... }:

{
  flake.modules.homeManager.base =
    { config, ... }:
    {
      xdg.configFile.phpactor = {
        recursive = true;
        source = config.lib.file.mkOutOfStoreSymlink "${inputs.dotfiles}/phpactor";
      };
    };
}
