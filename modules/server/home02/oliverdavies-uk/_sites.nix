{ domain, ports }:

let
  mkSite =
    {
      name,
      rootSuffix ? "",
      extraConfig ? "",
    }:

    let
      port = ports.nginx.${name};
      root = "/nginx-data/${name}${rootSuffix}";
      url = "${name}.${domain}";
    in
    {
      inherit
        extraConfig
        name
        port
        root
        url
        ;
    };

  noIndex = {
    extraConfig = ''
      add_header X-Robots-Tag "noindex, nofollow";
    '';
  };
in
[
  (mkSite { name = "books"; })

  (mkSite (
    {
      name = "eric";
      rootSuffix = "/public";
    }
    // noIndex
  ))

  (mkSite { name = "examples"; })
]
++ (
  [
    "bootstrap-with-tailwind"
    "files"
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
  |> map (name: { inherit name; } // noIndex)
  |> map mkSite
)
