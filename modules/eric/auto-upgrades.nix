{ config, ... }:

{
  flake.modules.nixos.eric =
    let
      inherit (config.flake.meta) repo;
    in
    {
      system.autoUpgrade = {
        enable = true;

        flake = repo.flakeUri;
        operation = "boot";
        upgrade = false;
      };

      programs.nh = {
        enable = true;

        clean = {
          enable = true;

          dates = "daily";
          extraArgs = "--keep 5";
        };
      };
    };
}
