{ config, inputs, ... }:

{
  flake.modules.nixos."nixosConfigurations/home01" = {
    imports = with inputs.self.modules.nixos; [
      pc

      server-acme
      server-audiobookshelf
      server-freshrss
      server-home-assistant
      server-homepage-dashboard
      server-immich
      server-jellyfin
      server-paperless
      server-tubearchivist
      server-uptime-kuma
      tailscale
    ];

    # TODO: remove once ZSH aliases have been refactored.
    home-manager.users.${config.flake.meta.owner.username}.imports =
      with config.flake.modules.homeManager; [
        dev
      ];
  };
}
