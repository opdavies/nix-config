{ lib, ... }:

let
  service = "homepage-dashboard";
in
{
  flake.modules.nixos."server-${service}" =
    { config, ... }:
    let
      cfg = config.homelab.services.homepage;

      homelab = config.homelab;

      inherit (lib)
        mkEnableOption
        mkOption
        mkIf
        types
        ;
    in
    {
      options.homelab.services.homepage = {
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
          glances.enable = true;

          ${service} = {
            enable = true;

            allowedHosts = "${cfg.url}";

            customCSS = ''
              #information-widgets {
                padding-left: 1.5rem;
                padding-right: 1.5rem;
              }

              div#footer {
                display: none;
              }

              .services-group.basis-full.flex-1.px-1.-my-1 {
                padding-bottom: 3rem;
              };
            '';

            settings = {
              layout = [
                {
                  Media = {
                    header = true;
                    style = "column";
                  };
                }
                {
                  Services = {
                    header = true;
                    style = "column";
                  };
                }
              ];

              headerStyle = "clean";
              hideVersion = "true";
              statusStyle = "dot";
            };

            services =
              let
                homepageCategories = [
                  "Media"
                  "Downloads"
                  "Services"
                  "Smart Home"
                ];

                hl = config.homelab.services;

                homepageServices =
                  x:
                  (lib.attrsets.filterAttrs (
                    _name: value: value ? homepage && value.homepage.category == x
                  ) homelab.services);
              in
              lib.lists.forEach homepageCategories (cat: {
                "${cat}" =
                  lib.lists.forEach (lib.attrsets.mapAttrsToList (name: _value: name) (homepageServices "${cat}"))
                    (x: {
                      "${hl.${x}.homepage.name}" = {
                        icon = hl.${x}.homepage.icon;
                        description = hl.${x}.homepage.description;
                        href = "https://${hl.${x}.url}";
                        siteMonitor = "https://${hl.${x}.url}";
                      };
                    });
              });
          };

          nginx.virtualHosts.${cfg.url} = {
            forceSSL = true;
            useACMEHost = cfg.useACMEHost;

            locations."/" = {
              proxyPass = "http://localhost:${toString config.services.${service}.listenPort}";
              recommendedProxySettings = true;
            };
          };
        };

        security.acme.certs.${cfg.useACMEHost}.extraDomainNames = [ cfg.url ];
      };
    };
}
