{
  flake.nixosModules."nixosConfigurations/home01".networking.firewall.allowedTCPPorts = [
    80
    443
  ];
}
