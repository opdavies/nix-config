{ lib, ... }:

{
  flake.modules.nixos.server-immich =
    { config, pkgs, ... }:
    let
      cfg = config.homelab.services.immich;

      inherit (lib)
        mkEnableOption
        mkIf
        mkOption
        types
        ;
    in
    {
      options.homelab.services.immich = {
        enable = mkEnableOption "Enable immich";

        homepage.category = mkOption {
          default = "Media";
          type = lib.types.str;
        };

        homepage.description = mkOption {
          default = "Self-hosted photo and video management solution.";
          type = lib.types.str;
        };

        homepage.icon = mkOption {
          default = "immich.png";
          type = lib.types.str;
        };

        homepage.name = mkOption {
          default = "Immich";
          type = lib.types.str;
        };

        url = mkOption {
          type = types.str;
        };

        useACMEHost = mkOption {
          type = types.str;
        };
      };

      config = mkIf cfg.enable {
        services.immich = {
          enable = true;

          mediaLocation = "/mnt/media/immich";
        };

        services.nginx.virtualHosts.${cfg.url} = {
          forceSSL = true;
          useACMEHost = cfg.useACMEHost;

          locations."/" = {
            proxyPass = "http://localhost:${toString config.services.immich.port}";
            proxyWebsockets = true;
            recommendedProxySettings = true;
          };
        };

        security.acme.certs.${cfg.useACMEHost}.extraDomainNames = [ cfg.url ];

        environment.systemPackages = with pkgs; [
          immich-cli
          immich-go
        ];
      };
    };
}
