{ config, inputs, ... }:

{
  flake.modules.nixos."nixosConfigurations/t480" = {
    imports = with config.flake.modules.nixos; [
      inputs.agenix.nixosModules.default
      inputs.nixos-hardware.nixosModules.common-gpu-intel
      inputs.nixos-hardware.nixosModules.lenovo-thinkpad-t480

      desktop
      media-production
      tailscale
      wifi
    ];

    home-manager.users.${config.flake.meta.owner.username}.imports =
      with config.flake.modules.homeManager; [
        browser-firefox
        desktop
        dev
      ];
  };
}
