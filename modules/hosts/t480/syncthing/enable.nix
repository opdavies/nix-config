{ config, ... }:

{
  flake.nixosModules."nixosConfigurations/t480" = {
    home-manager.users.${config.flake.meta.owner.username}.services.syncthing.enable = true;
  };
}
