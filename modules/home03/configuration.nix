{ config, inputs, ... }:

{
  flake.modules.nixos."nixosConfigurations/home03" =
    { outputs, pkgs, ... }:
    {
      imports = with config.flake.modules.nixos; [
        inputs.agenix.nixosModules.default

        desktop
        gui
      ];

      home-manager.users.opdavies.imports = with config.flake.modules.homeManager; [
        dev
      ];

      nixpkgs.overlays = with outputs.overlays; [
        additions
        stable-packages
      ];

      boot.loader.efi.canTouchEfiVariables = true;
      boot.loader.systemd-boot.enable = true;

      networking.hostName = "home03";

      networking.networkmanager.enable = true;

      programs.firefox.enable = true;

      system.stateVersion = "25.05";

      services.xserver.enable = true;
      services.xserver.displayManager.startx.enable = true;
    };
}
