{ config, ... }:

{
  config.flake.modules.homeManager.suckless = {
    imports = with config.flake.modules.homeManager; [ dwm ];
  };
}
