{ config, ... }:

{
  flake.homeModules.base.programs.git = {
    settings.user = {
      email = config.flake.meta.owner.email;
      name = config.flake.meta.owner.name;
    };
  };
}
