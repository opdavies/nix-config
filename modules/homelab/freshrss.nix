{ lib, ... }:

{
  flake.modules.nixos.server-freshrss =
    { config, ... }:
    let
      cfg = config.homelab.services.freshrss;

      inherit (lib)
        mkEnableOption
        mkOption
        mkIf
        types
        ;
    in
    {
      options.homelab.services.freshrss = {
        enable = mkEnableOption "Enable freshrss";

        homepage.category = mkOption {
          default = "Services";
          type = lib.types.str;
        };

        homepage.description = mkOption {
          default = "A self-hosted RSS and Atom feed aggregator.";
          type = lib.types.str;
        };

        homepage.icon = mkOption {
          default = "freshrss.png";
          type = lib.types.str;
        };

        homepage.name = mkOption {
          default = "FreshRSS";
          type = lib.types.str;
        };

        useACMEHost = mkOption {
          type = types.str;
        };

        url = mkOption {
          type = types.str;
        };
      };

      config = mkIf cfg.enable {
        services.freshrss = {
          enable = true;

          baseUrl = "https://${cfg.url}";
          passwordFile = config.age.secrets.freshrss-password-file.path;
          virtualHost = cfg.url;
        };

        services.nginx.virtualHosts.${cfg.url} = {
          useACMEHost = cfg.useACMEHost;
          forceSSL = true;
        };

        security.acme.certs.${cfg.useACMEHost}.extraDomainNames = [ cfg.url ];
      };
    };
}
