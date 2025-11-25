{ inputs, lib, ... }:

{
  flake.modules.nixos."nixosConfigurations/home01" =
    { config, pkgs, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        server-acme
        server-freshrss
        server-immich
        server-jellyfin
        server-paperless
        user-eric
      ];

      homelab.services.acme =
        let
          domain = "opdavies.uk";
        in
        {
          enable = true;

          extraDomainNames = [
            config.homelab.services.freshrss.url
            config.homelab.services.jellyfin.url
          ];

          inherit domain;
        };

      homelab.services.freshrss = {
        enable = true;

        useACMEHost = "opdavies.uk";
        url = "freshrss.opdavies.uk";
      };

      homelab.services.immich = {
        enable = true;

        useACMEHost = "opdavies.uk";
        url = "photos.opdavies.uk";
      };

      homelab.services.jellyfin = {
        enable = true;

        useACMEHost = "opdavies.uk";
        url = "jellyfin.opdavies.uk";
      };

      homelab.services.paperless = {
        enable = true;

        useACMEHost = "opdavies.uk";
        url = "paperless.opdavies.uk";
      };

      nix.settings = {
        auto-optimise-store = true;

        experimental-features = [
          "nix-command"
          "flakes"
        ];

        warn-dirty = false;
      };

      networking.hostName = "home01";

      system.stateVersion = "25.05";

      boot.loader.efi.canTouchEfiVariables = true;
      boot.loader.systemd-boot.enable = true;

      networking.networkmanager.enable = true;

      time.timeZone = "Europe/London";

      i18n.defaultLocale = "en_GB.UTF-8";

      i18n.extraLocaleSettings = {
        LC_ADDRESS = "en_GB.UTF-8";
        LC_IDENTIFICATION = "en_GB.UTF-8";
        LC_MEASUREMENT = "en_GB.UTF-8";
        LC_MONETARY = "en_GB.UTF-8";
        LC_NAME = "en_GB.UTF-8";
        LC_NUMERIC = "en_GB.UTF-8";
        LC_PAPER = "en_GB.UTF-8";
        LC_TELEPHONE = "en_GB.UTF-8";
        LC_TIME = "en_GB.UTF-8";
      };

      services.xserver.xkb = {
        layout = "gb";
        variant = "";
      };

      console.keyMap = "uk";

      users.users.opdavies = {
        isNormalUser = true;
        description = "Oliver Davies";
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
        packages = [ ];
        shell = pkgs.zsh;
      };

      nixpkgs.config.allowUnfree = true;

      services.openssh.enable = true;

      security.sudo.wheelNeedsPassword = false;

      programs.zsh.enable = true;
      programs.zsh.interactiveShellInit = ''
        clear
        ${lib.getExe pkgs.fastfetch}
      '';

      environment.systemPackages = with pkgs; [
        cryptsetup
      ];

      age.secrets = {
        cloudflare.file = ../../../../secrets/cloudflare.age;
        freshrss-password-file.file = ../../../../secrets/freshrss-password-file.age;
      };

      networking.firewall.allowedTCPPorts = [
        80
        443
      ];
    };
}
