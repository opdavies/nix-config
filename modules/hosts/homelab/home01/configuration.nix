{ inputs, lib, ... }:

{
  flake.modules.nixos."nixosConfigurations/home01" =
    { pkgs, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        server-acme
        server-audiobookshelf
        server-freshrss
        server-home-assistant
        server-homepage-dashboard
        server-immich
        server-jellyfin
        server-paperless
        server-tubearchivist
        server-uptime-kuma
        tailscale
        users-eric
      ];

      homelab.services =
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

          tubearchivist.enable = true;
          tubearchivist.url = "tubearchivist.${domain}";
          tubearchivist.useACMEHost = domain;

          uptime-kuma.enable = true;
          uptime-kuma.url = "uptime.${domain}";
          uptime-kuma.useACMEHost = domain;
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
