{ inputs, ... }:

{
  flake.nixosModules."nixosConfigurations/home02" = {
    imports = with inputs.self.nixosModules; [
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
