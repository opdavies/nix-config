{
  flake.nixosModules."nixosConfigurations/t480" = {
    security.sudo.wheelNeedsPassword = false;
  };
}
