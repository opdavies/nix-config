{
  homelab = {
    enable = true;

    cloudflared.tunnelId = "e1514105-327f-4984-974e-e2fbaca76466";

    domain = "oliverdavies.uk";

    services = {
      audiobookshelf.enable = true;
      home-assistant.enable = true;
      homepage-dashboard.enable = true;
      freshrss.enable = true;
      paperless.enable = true;
      peertube.enable = true;
      tubearchivist.enable = true;
      uptime-kuma.enable = true;
      vaultwarden.enable = false;
    };
  };
}
