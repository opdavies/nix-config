{
  flake.modules.nixos."nixosConfigurations/home01".homelab.services =
    let
      domain = "opdavies.uk";
    in
    {
      acme.domain = domain;
      acme.enable = true;

      audiobookshelf.enable = true;
      audiobookshelf.url = "audiobookshelf.${domain}";
      audiobookshelf.useACMEHost = domain;

      freshrss.enable = true;
      freshrss.url = "freshrss.${domain}";
      freshrss.useACMEHost = domain;

      home-assistant.enable = true;
      home-assistant.url = "home.${domain}";
      home-assistant.useACMEHost = domain;

      homepage.enable = true;
      homepage.url = "home01.${domain}";
      homepage.useACMEHost = domain;

      immich.enable = true;
      immich.url = "photos.${domain}";
      immich.useACMEHost = domain;

      jellyfin.enable = true;
      jellyfin.url = "jellyfin.${domain}";
      jellyfin.useACMEHost = domain;

      paperless.enable = true;
      paperless.url = "paperless.${domain}";
      paperless.useACMEHost = domain;

      tubearchivist.enable = false;
      tubearchivist.url = "tubearchivist.${domain}";
      tubearchivist.useACMEHost = domain;

      uptime-kuma.enable = true;
      uptime-kuma.url = "uptime.${domain}";
      uptime-kuma.useACMEHost = domain;
    };
}
