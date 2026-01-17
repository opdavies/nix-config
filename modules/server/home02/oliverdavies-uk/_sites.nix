{ domain, ports }:

let
  mkSite =
    name: overrides:

    let
      root = "/nginx-data/${name}" + (overrides.rootSuffix or "");
      port = ports.nginx.${name};
      url = "${name}.${domain}";
    in
    {
      inherit
        name
        port
        root
        url
        ;
      extraConfig = "";
    }
    // overrides;

in
[
  (mkSite "books" { })

  (mkSite "eric" {
    rootSuffix = "/public";
    extraConfig = ''
      add_header X-Robots-Tag "noindex, nofollow";
    '';
  })

  (mkSite "examples" { })

  (mkSite "files" {
    extraConfig = ''error_page 404 =302 https://www.oliverdavies.uk;'';
  })
]
++
  map
    (
      domain:
      mkSite domain {
        extraConfig = ''
          add_header X-Robots-Tag "noindex, nofollow";
        '';
      }
    )
    [
      "bootstrap-with-tailwind"
      "florida-drupalcamp-tailwind-css"
      "luke"
      "phpsw-sculpin-demo"
      "rebuilding-acquia"
      "rebuilding-bartik"
      "rebuilding-bristol-js"
      "rebuilding-symfony"
      "tailwindcss-demo"
      "talking-drupal-tailwindcss"
      "wp-tailwind"
      "zet"
    ]
