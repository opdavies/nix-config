{ lib, ... }:

{
  flake.modules.nixos.server-paperless =
    { config, ... }:
    let
      cfg = config.homelab.services.paperless;

      inherit (lib)
        mkEnableOption
        mkIf
        mkOption
        types
        ;
    in
    {
      options.homelab.services.paperless = {
        enable = mkEnableOption "Enable paperless";

        url = mkOption {
          type = types.str;
        };

        useACMEHost = mkOption {
          type = types.str;
        };
      };

      config = mkIf cfg.enable {
        services.paperless = {
          enable = true;

          dataDir = "/mnt/media/paperless";
          domain = cfg.url;
        };

        services.nginx.virtualHosts."${cfg.url}" = {
          forceSSL = true;
          useACMEHost = cfg.useACMEHost;

          locations."/" = {
            proxyPass = "http://localhost:${toString config.services.paperless.port}";
            recommendedProxySettings = true;
          };
        };

        security.acme.certs.${cfg.useACMEHost}.extraDomainNames = [ cfg.url ];
      };
    };
}
