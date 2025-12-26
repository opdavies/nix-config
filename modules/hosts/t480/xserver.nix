{
  flake.modules.nixos."nixosConfigurations/t480" = {
    services.xserver = {
      enable = true;

      displayManager.startx.enable = true;

      xkb = {
        layout = "gb";
        variant = "";
      };
    };
  };
}
