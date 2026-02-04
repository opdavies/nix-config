{ config, ... }:

{
  nixpkgs.allowedUnfreePackages = [ "slack" ];

  flake.nixosModules."nixosConfigurations/t480" =
    { pkgs, ... }:
    {
      users.users."${config.flake.meta.owner.username}".packages = [ pkgs.slack ];
    };
}
