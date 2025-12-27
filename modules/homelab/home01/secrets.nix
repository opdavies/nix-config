{ self, ... }:

{
  flake.modules.nixos."nixosConfigurations/home01".age.secrets = {
    cloudflare.file = "${self}/secrets/cloudflare.age";
    freshrss-password-file.file = "${self}/secrets/freshrss-password-file.age";
  };
}
