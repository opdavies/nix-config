{ self, ... }:

{
  flake.modules.nixos."nixosConfigurations/home02".age.secrets = {
    cloudflare.file = "${self}/secrets/cloudflare.age";
    cloudflared.file = "${self}/secrets/cloudflared-credentials2.age";
  };
}
