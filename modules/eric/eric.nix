{ config, lib, ... }:

let
  inherit (lib) mkForce;
in
{
  flake = {
    meta.eric = {
      name = "Eric Davies";
      username = "eric";
    };

    nixosModules.eric = {
      users.users.${config.flake.meta.eric.username} = {
        description = config.flake.meta.eric.name;
        isNormalUser = true;
        initialPassword = mkForce "";
      };
    };
  };
}
