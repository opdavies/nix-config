{
  flake.modules.nixos."nixosConfigurations/t480" = {
    security.sudo.wheelNeedsPassword = false;
  };
}
