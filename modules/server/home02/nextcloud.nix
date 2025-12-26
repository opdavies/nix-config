{ lib, self, ... }:

let
  service = "nextcloud";
in
{
  flake.modules.nixos."server-${service}" =
    { config, pkgs, ... }:
    let
      inherit (lib)
        mkEnableOption
        mkIf
        mkOption
        types
        ;

      cfg = config.homelab.services.${service};
    in
    {
      options.homelab.services.${service} = {
        enable = mkEnableOption "Enable ${service}";

        cloudflareTunnelId = mkOption {
          type = types.str;
        };

        hostName = mkOption {
          type = types.str;
        };
      };

      config = mkIf cfg.enable {
        services.${service} = {
          enable = true;

          config.adminpassFile = config.age.secrets.nextcloud-admin-pass-file.path;
          config.dbtype = "sqlite";
          hostName = cfg.hostName;
          https = true;
          package = pkgs.nextcloud31;

          extraApps = {
            inherit (config.services.nextcloud.package.packages.apps) calendar notes;
          };
          extraAppsEnable = true;
        };

        services.cloudflared.tunnels."${cfg.cloudflareTunnelId}".ingress = {
          ${config.services.${service}.hostName} = "http://localhost";
        };

        age.secrets = {
          nextcloud-admin-pass-file.file = "${self}/secrets/nextcloud-admin-pass-file.age";
        };
      };
    };
}
