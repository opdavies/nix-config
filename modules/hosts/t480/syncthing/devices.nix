{ config, ... }:

{
  flake.nixosModules."nixosConfigurations/t480" = {
    home-manager.users.${config.flake.meta.owner.username}.services.syncthing.settings.devices = {
      phone.id = "BODZKCB-BHKKKG5-STBWMCU-WC4RNOU-GEGW6DJ-5RZGHE3-33QVCHU-QMHMJAW";
    };
  };
}
