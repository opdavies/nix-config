{ inputs, ... }:

{
  flake.modules.nixos."nixosConfigurations/home01".imports = with inputs.self.modules.nixos; [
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
}
