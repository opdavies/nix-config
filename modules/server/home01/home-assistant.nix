{ lib, ... }:

let
  service = "home-assistant";
in
{
  flake.modules.nixos."server-${service}" =
    { config, ... }:
    let
      cfg = config.homelab.services.${service};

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
          default = "Home automation software.";
          type = lib.types.str;
        };

        homepage.icon = mkOption {
          default = "home-assistant.png";
          type = lib.types.str;
        };

        homepage.name = mkOption {
          default = "Home Assistant";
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
          home-assistant = {
            enable = true;

            config = {
              external_url = "https://${cfg.url}";
              name = "Home";
              time_zone = "Europe/London";
              unit_system = "metric";

              http = {
                trusted_proxies = [
                  "127.0.0.1"
                  "::1"
                ];
                use_x_forwarded_for = true;
              };

              mobile_app = { };
              # sia = { };
            };

            extraComponents = [
              "default_config"
              "elgato"
              "hive"
              "met"
              "mobile_app"
              # "sia"
              "tplink"
              "tplink_tapo"
              "weather"
              "webostv"
              "wiz"
            ];

            extraPackages =
              python3Packages: with python3Packages; [
                setuptools
              ];

            openFirewall = true;
          };

          nginx.virtualHosts."${cfg.url}" = {
            forceSSL = true;
            useACMEHost = cfg.useACMEHost;

            locations."/" = {
              proxyPass = "http://localhost:${toString config.services.${service}.config.http.server_port}";
              proxyWebsockets = true;
              recommendedProxySettings = true;
            };
          };
        };

        security.acme.certs.${cfg.useACMEHost}.extraDomainNames = [ cfg.url ];
      };
    };
}
