{
  flake.modules.nixos.nginx-oliverdavies-uk =
    { config, ... }:
    let
      domain = "oliverdavies.uk";

      ports = import ./_ports.nix;

      sites = import ./_sites.nix { inherit domain ports; };

      generatedIngresses = builtins.listToAttrs (
        map (site: {
          name = site.url;
          value = "http://localhost:${toString site.port}";
        }) sites
      );

      generatedVhosts = builtins.listToAttrs (
        map (site: {
          name = site.url;
          value = {
            root = site.root;

            listen = [
              {
                addr = "localhost";
                port = site.port;
              }
            ];

            locations."/" = {
              tryFiles = "$uri $uri.html $uri/index.html =404";
            };

            extraConfig = site.extraConfig;
          };
        }) sites
      );

      redirects = builtins.concatStringsSep "\n" (
        map (r: "rewrite ^${r.from}/?$ ${r.to} redirect;") (import ./_redirects.nix)
      );
    in
    {
      security.acme = {
        acceptTerms = true;

        certs.${domain} = {
          dnsProvider = "cloudflare";
          domain = "${domain}";
          email = "oliver@oliverdavies.uk";
          environmentFile = config.age.secrets.cloudflare.path;
          extraDomainNames = [ "www.${domain}" ];
          webroot = null;
        };
      };

      services.nginx =
        let
          hugo = {
            root = "/nginx-data/oliverdavies-hugo";
          };

          sculpin = {
            root = "/nginx-data/oliverdavies-sculpin";
          };
        in
        {
          enable = true;

          virtualHosts = {
            "www.${domain}" =
              let
                mkHugoLocations =
                  {
                    exact ? [ ],
                    prefix ? [ ],
                  }:
                  (builtins.listToAttrs (
                    map (path: {
                      name = "= ${path}";

                      value = {
                        root = hugo.root;
                        tryFiles = "$uri $uri.html $uri/index.html =404";
                      };
                    }) exact
                  ))
                  // (builtins.listToAttrs (
                    map (path: {
                      name = "^~ ${path}/";

                      value = {
                        root = hugo.root;
                        tryFiles = "$uri $uri.html $uri.html $uri/index.html =404";
                      };
                    }) prefix
                  ));
              in
              {
                root = sculpin.root;

                listen = [
                  {
                    addr = "localhost";
                    port = ports.nginx.oliverdavies;
                  }
                ];

                locations =
                  mkHugoLocations {
                    exact = [
                      "/"
                      "/blog"
                      "/automated-testing"
                      "/bcm"
                      "/bco"
                      "/books"
                      "/brumphp"
                      "/build-configs"
                      "/dcg"
                      "/drupalcamp-ghent"
                      "/drupal-london"
                      "/drupal-upgrade"
                      "/examples"
                      "/homelab"
                      "/mentor"
                      "/mob"
                      "/phpberks"
                      "/podcast"
                      "/presentations"
                      "/press"
                      "/sfs"
                      "/speaker"
                      "/sponsor"
                      "/things-about-php"
                      "/uses"
                    ];
                    prefix = [
                      "/blog"
                      "/build" # Needed for CSS.
                      "/daily"
                      "/dailys"
                      "/notes"
                      "/podcast"
                      "/presentations"
                    ];
                  }
                  // {
                    "/".tryFiles = "$uri $uri.html $uri/index.html =404";
                  };

                extraConfig = ''
                  port_in_redirect off;

                  # Remove trailing slashes.
                  rewrite ^/(.*)/$ /$1 permanent;

                  error_page 404 /404;

                  rewrite ^/talks/archive/?$ /talks permanent;
                  rewrite ^/talks/(.*)$ /presentations/$1 permanent;
                  rewrite ^/talks/?$ /presentations permanent;

                  ${redirects}
                '';
              };
          }
          // generatedVhosts;
        };

      services.cloudflared = {
        enable = true;

        tunnels."c1537889-81ac-4d41-b80d-9657f8db30c7" = {
          credentialsFile = config.age.secrets.cloudflared.path;
          default = "http_status:404";
          ingress = {
            "www.${domain}" = "http://localhost:${toString ports.nginx.oliverdavies}";
          }
          // generatedIngresses;
        };
      };
    };
}
