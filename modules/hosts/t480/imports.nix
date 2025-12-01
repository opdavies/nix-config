{ config, ... }:

{
  flake.modules.nixos."nixosConfigurations/t480" = {
    imports = with config.flake.modules.nixos; [
      desktop
      wifi
    ];

    home-manager.users.${config.flake.meta.owner.username}.imports =
      with config.flake.modules.homeManager; [ suckless ];
  };
}
