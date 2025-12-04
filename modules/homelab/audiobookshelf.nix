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
