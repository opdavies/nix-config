{ config, lib, ... }:

{
  options.nixpkgs.allowedUnfreePackages = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
  };

  config.flake =
    let
      predicate = pkg: builtins.elem (lib.getName pkg) config.nixpkgs.allowedUnfreePackages;
    in
    {
      nixosModules.base.nixpkgs.config.allowUnfreePredicate = predicate;

      modules.homeManager.base = args: {
        nixpkgs.config = lib.mkIf (!(args.hasGlobalPkgs or false)) {
          allowUnfreePredicate = predicate;
        };
      };

      meta.nixpkgs.allowedUnfreePackages = config.nixpkgs.allowedUnfreePackages;
    };
}
