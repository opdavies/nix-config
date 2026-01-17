{ inputs, ... }:

{
  flake.modules.nixos."nixosConfigurations/home02" = {
    imports = with inputs.self.modules.nixos; [
      base

      inputs.agenix.nixosModules.default

      nginx-oliverdavies-uk
      nginx-ponthir-taekwondo
      server-forgejo
      server-nextcloud
      server-peertube
      tailscale
    ];
  };
}
