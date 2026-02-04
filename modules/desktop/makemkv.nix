{ config, ... }:

{
  nixpkgs.allowedUnfreePackages = [ "makemkv" ];

  flake.nixosModules.desktop =
    { pkgs, ... }:
    {
      boot.kernelModules = [ "sg" ];

      environment.systemPackages = with pkgs; [ makemkv ];

      users.users.${config.flake.meta.owner.username}.extraGroups = [ "cdrom" ];
    };
}
