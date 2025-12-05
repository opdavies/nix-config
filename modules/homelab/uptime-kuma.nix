{ lib, ... }:

let
  service = "uptime-kuma";
in
{
  flake.modules.nixos."server-${service}" =
    { config, ... }:
    let
      cfg = homelab.services.${service};
      homelab = config.homelab;

      inherit (lib)
        mkEnableOption
        mkIf
        mkOption
        types
        ;
    in
    {
      options.homelab.services.${service} = {
        enable = mkEnableOption "Enable ${service}";

        homepage.category = mkOption {
          default = "Services";
          type = lib.types.str;
        };

        homepage.description = mkOption {
          default = "A fancy self-hosted monitoring tool.";
          type = lib.types.str;
        };

        homepage.icon = mkOption {
          default = "uptime-kuma.svg";
          type = lib.types.str;
        };

        homepage.name = mkOption {
          default = "Uptime Kuma";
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
        services = {
          ${service}.enable = true;

          nginx.virtualHosts.${cfg.url} = {
            forceSSL = true;
            useACMEHost = cfg.useACMEHost;

            locations."/" = {
              proxyPass = "http://localhost:${toString config.services.${service}.settings.PORT}";
              recommendedProxySettings = true;
            };
          };
        };

        security.acme.certs.${cfg.useACMEHost}.extraDomainNames = [ cfg.url ];
      };
    };
}
