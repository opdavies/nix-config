{ config, inputs, ... }:

{
  flake.nixosModules."nixosConfigurations/PW05CH3L" = {
    imports = with config.flake.nixosModules; [
      inputs.agenix.nixosModules.default

      base
    ];

    home-manager.users.${inputs.self.meta.owner.username}.imports =
      with config.flake.modules.homeManager; [ dev ];
  };
}
