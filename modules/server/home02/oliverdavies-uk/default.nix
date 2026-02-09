{
  flake.nixosModules.nginx-oliverdavies-uk =
    { config, ... }:

    let
      domain = "oliverdavies.uk";

      ports = import ./_ports.nix;
      sites = import ./_sites.nix { inherit domain ports; };

      mkIngress = site: {
        name = site.url;
        value = "http://localhost:${toString site.port}";
      };

      mkVhost = site: {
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
      };

      generatedIngresses = sites |> map mkIngress |> builtins.listToAttrs;

      generatedVhosts = sites |> map mkVhost |> builtins.listToAttrs;

      redirects =
        import ./_redirects.nix
        |> map (r: "rewrite ^${r.from}/?$ ${r.to} redirect;")
        |> builtins.concatStringsSep "\n";
    in
    {
      security.acme = {
        acceptTerms = true;

        certs.${domain} = {
          dnsProvider = "cloudflare";
          domain = domain;
          email = "oliver@oliverdavies.uk";
          environmentFile = config.age.secrets.cloudflare.path;
          extraDomainNames = [ "www.${domain}" ];
          webroot = null;
        };
      };

      services.nginx = {
        enable = true;

        virtualHosts = {
          "www.${domain}" = {
            root = "/nginx-data/oliverdavies.uk";

            listen = [
              {
                addr = "localhost";
                port = ports.nginx.oliverdavies;
              }
            ];

            locations."/".tryFiles = "$uri $uri.html $uri/index.html =404";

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
