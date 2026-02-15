{ config, ... }:

{
  flake.nixosModules."nixosConfigurations/t480" = {
    home-manager.users.${config.flake.meta.owner.username}.services.syncthing.settings.folders = {
      "/home/opdavies/Documents/wiki" = {
        devices = [ "phone" ];
        id = "wiki";
      };
    };
  };
}
