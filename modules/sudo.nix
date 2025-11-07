{ config, ... }:

{
  flake.modules.nixos.pc = {
    users.users.${config.flake.meta.owner.username}.extraGroups = [ "wheel" ];
  };
}
