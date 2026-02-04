{ config, ... }:

{
  flake.nixosModules.pc = {
    users.users.${config.flake.meta.owner.username}.extraGroups = [ "wheel" ];
  };
}
