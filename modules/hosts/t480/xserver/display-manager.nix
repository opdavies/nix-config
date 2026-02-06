{
  flake.nixosModules."nixosConfigurations/t480".services.xserver = {
    displayManager.startx.enable = true;
  };
}
