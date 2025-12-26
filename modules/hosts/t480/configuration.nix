{ inputs, config, ... }:

{
  flake.modules.nixos."nixosConfigurations/t480" =
    { outputs, pkgs, ... }:
    {
      nixpkgs.overlays = [
        inputs.nur.overlays.default

        outputs.overlays.additions
        outputs.overlays.modifications
        outputs.overlays.stable-packages
      ];

      services = {
        auto-cpufreq.enable = true;
        geoclue2.enable = true;
        gvfs.enable = true;
        power-profiles-daemon.enable = false;
        printing.enable = true;
        pulseaudio.enable = false;
        thermald.enable = true;
        throttled.enable = true;
        upower.enable = true;
      };

      boot = {
        loader = {
          systemd-boot.enable = true;
          systemd-boot.configurationLimit = 10;

          efi.canTouchEfiVariables = true;
        };
      };

      systemd.settings.Manager = {
        DefaultTimeoutStopSec = "10s";
      };

      networking.networkmanager.enable = true;

      security = {
        polkit.enable = true;
        rtkit.enable = true;
      };

      environment.systemPackages = with pkgs; [
        abook
        acpi
        arandr
        asunder
        blanket
        brightnessctl
        cdrkit
        cpufrequtils
        dvdbackup
        dvdplusrwtools
        ffmpegthumbnailer
        gimp3
        gtypist
        hunspellDicts.en-gb-large
        isync
        kdePackages.kdenlive
        kdePackages.okular
        libnotify
        libreoffice
        meslo-lg
        nextcloud-client
        nixpkgs-2411.gscan2pdf
        obs-studio
        pam_gnupg
        pamixer
        pavucontrol
        peek
        pmutils
        shotwell
        sxiv
        xcape
        xsel
        yt-dlp
      ];

      services.logind.settings.Login = {
        HandleLidSwitch = "supend-then-hibernate";
        HandleLidSwitchExternalPower = "ignore";
        HandlePowerKey = "supend-then-hibernate";
      };

      security.sudo.wheelNeedsPassword = false;

      home-manager.users.${config.flake.meta.owner.username}.imports =
        with config.flake.modules.homeManager; [
          browser-firefox
          dev
        ];
    };
}
