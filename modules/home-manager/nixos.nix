{
  config,
  inputs,
  lib,
  ...
}:

{
  imports = [
    inputs.home-manager.flakeModules.home-manager
  ];

  flake.nixosModules = {
    base = {
      imports = [
        inputs.home-manager.nixosModules.home-manager
      ];

      home-manager = {
        extraSpecialArgs.hasGlobalPkgs = true;
        useGlobalPkgs = true;

        # https://github.com/nix-community/home-manager/issues/6770
        # useUserPackages = true;

        users.${config.flake.meta.owner.username}.imports = [
          (
            { osConfig, ... }:

            {
              home.stateVersion = lib.mkForce osConfig.system.stateVersion;
            }
          )

          config.flake.homeModules.base
        ];
      };
    };

    desktop.home-manager.users.${config.flake.meta.owner.username}.imports = [
      config.flake.homeModules.gui
    ];
  };
}
