{ config, inputs, ... }:

{
  flake.modules.nixos."nixosConfigurations/PW05CH3L" = {
    imports = with config.flake.modules.nixos; [
      inputs.agenix.nixosModules.default

      base
    ];

    home-manager.users.${inputs.self.meta.owner.username}.imports =
      with config.flake.modules.homeManager; [ dev ];
  };
}
