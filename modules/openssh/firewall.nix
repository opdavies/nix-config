{ lib, ... }:

{
  flake.nixosModules.pc.services.openssh.openFirewall = lib.mkForce true;
}
