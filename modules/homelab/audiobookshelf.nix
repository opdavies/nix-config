{ lib, ... }:

let
  service = "audiobookshelf";
in
{
  flake.modules.nixos."server-${service}" =
    { config, ... }:
    let
      cfg = config.homelab.services.${service};

      inherit (lib)
        mkEnableOption
        mkOption
        mkIf
        types
        ;
    in
    {
      options.homelab.services.${service} = {
        enable = mkEnableOption "Enable ${service}";

        homepage.category = mkOption {
          default = "Media";
          type = lib.types.str;
        };

        homepage.description = mkOption {
          default = "Self-hosted audiobook and podcast server.";
          type = lib.types.str;
        };

        homepage.icon = mkOption {
          default = "audiobookshelf.svg";
          type = lib.types.str;
        };

        homepage.name = mkOption {
          default = "Audio Bookshelf";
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
              proxyPass = "http://localhost:${toString config.services.${service}.port}";
              proxyWebsockets = true;

              extraConfig = ''
                # Allow large file uploads
                client_max_body_size 10240M;
              '';
            };
          };
        };

        security.acme.certs.${cfg.useACMEHost}.extraDomainNames = [ cfg.url ];
      };
    };
}
