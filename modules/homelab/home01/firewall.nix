{
  flake.modules.nixos."nixosConfigurations/home01".networking.firewall.allowedTCPPorts = [
    80
    443
  ];
}
