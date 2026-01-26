{
  flake.modules.nixos."nixosConfigurations/epic-pc" = {
    services.printing.enable = true;

    services.avahi = {
      enable = true;

      nssmdns4 = true;
      openFirewall = true;

      publish = {
        enable = true;
        addresses = true;
      };
    };
  };
}
