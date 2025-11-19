{
  flake.modules.nixos."nixosConfigurations/home02".services.nginx = {
    enable = true;
  };
}
