{ lib, ... }:

{
  flake.modules.nixos.server-jellyfin =
    { config, ... }:
    let
      cfg = config.homelab.services.jellyfin;

      inherit (lib)
        mkEnableOption
        mkIf
        mkOption
        types
        ;
    in
    {
      options.homelab.services.jellyfin = {
        enable = mkEnableOption "Enable jellyfin";

        useACMEHost = mkOption {
          type = types.str;
        };

        url = mkOption {
          type = types.str;
        };
      };

      config = mkIf cfg.enable {
        services.jellyfin.enable = true;

        services.nginx = {
          enable = true;

          virtualHosts."${cfg.url}" = {
            forceSSL = true;
            useACMEHost = cfg.useACMEHost;

            locations."/" = {
              proxyPass = "http://localhost:8096";
              recommendedProxySettings = true;

              extraConfig = ''
                proxy_buffering off;
              '';
            };
          };
        };

        users.users.${config.services.nginx.user}.extraGroups = [ "acme" ];

        security.acme.certs.${cfg.useACMEHost}.extraDomainNames = [ cfg.url ];
      };
    };
}
