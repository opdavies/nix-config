{ inputs, lib, ... }:

{
  flake.modules.nixos.server-acme =
    { config, ... }:
    let
      cfg = config.homelab.services.acme;

      inherit (lib)
        mkEnableOption
        mkIf
        mkOption
        types
        ;
    in
    {
      imports = [
        inputs.agenix.nixosModules.default
      ];

      options.homelab.services.acme = {
        enable = mkEnableOption "Enable acme server";

        domain = mkOption {
          type = types.str;
        };

        extraDomainNames = mkOption {
          default = [ ];
          type = types.listOf types.str;
        };
      };

      config = mkIf cfg.enable {
        security.acme = {
          acceptTerms = true;

          certs = {
            "${cfg.domain}" = {
              domain = "${cfg.domain}";
              dnsProvider = "cloudflare";
              email = "oliver@oliverdavies.uk";
              environmentFile = config.age.secrets.cloudflare.path;
              extraDomainNames = cfg.extraDomainNames;
              reloadServices = [ "nginx" ];
              webroot = null;
            };
          };
        };
      };
    };
}
