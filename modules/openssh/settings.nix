{ lib, ... }:

{
  flake.nixosModules.pc.services.openssh.settings = {
    PasswordAuthentication = false;
    PermitRootLogin = lib.mkForce "no";
  };
}
