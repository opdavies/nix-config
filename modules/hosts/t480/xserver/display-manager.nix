{
  flake.modules.nixos."nixosConfigurations/t480".services.xserver = {
    displayManager.startx.enable = true;
  };
}
