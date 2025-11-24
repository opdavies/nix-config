{
  flake.modules.nixos."nixosConfigurations/home01".homelab =
    { config, ... }:
    let
      domain = "opdavies.uk";
    in
    {
      services.acme = {
        enable = true;

        extraDomainNames = [
          config.homelab.services.jellyfin.url
        ];

        inherit domain;
      };

      services.jellyfin = {
        enable = true;

        useACMEHost = domain;
        url = "jellyfin.${domain}";
      };
    };
}
