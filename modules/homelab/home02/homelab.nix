{ config, ... }:

{
  flake.modules.nixos."nixosConfigurations/home02" = {
    homelab.services =
      let
        cloudflareTunnelId = "c1537889-81ac-4d41-b80d-9657f8db30c7";
        domain = "oliverdavies.uk";
      in
      {
        forgejo = {
          inherit cloudflareTunnelId;

          enable = true;

          domain = config.flake.meta.accounts.forgejo.domain;
          sshDomain = "ssh.oliverdavies.uk";
        };

        nextcloud = {
          inherit cloudflareTunnelId;

          enable = true;

          hostName = "cloud.${domain}";
        };

        peertube = {
          inherit cloudflareTunnelId;

          enable = true;

          domain = "videos.oliverdavies.uk";
        };
      };
  };
}
