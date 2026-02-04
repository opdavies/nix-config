{ self, ... }:

{
  flake.nixosModules."nixosConfigurations/t480" = {
    age.secrets = {
      cloudflare.file = "${self}/secrets/cloudflare.age";
    };
  };
}
