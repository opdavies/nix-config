{ inputs, ... }:

{
  flake.nixosModules."nixosConfigurations/t480" =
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

        avahi.enable = true;
        avahi.nssmdns4 = true;
        avahi.openFirewall = true;
        avahi.publish.addresses = true;
        avahi.publish.enable = true;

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
        gtypist
        hunspellDicts.en-gb-large
        isync
        kdePackages.okular
        libnotify
        libreoffice
        meslo-lg
        nixpkgs-2411.gscan2pdf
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

        (pkgs.writeShellApplication {
          name = "convert-audiobook";

          runtimeInputs = with pkgs; [
            aaxtomp3
            audible-cli
          ];

          text = ''
            if [[ $# -eq 0 ]]; then
              echo "Usage: $(basename "$0") <file>"

              exit 1
            fi

            file="''$1"

            aaxtomp3 \
              --authcode "$(audible activation-bytes)" \
              --flac \
              --single \
              "$file"
          '';
        })
      ];

      services.logind.settings.Login = {
        HandleLidSwitch = "supend-then-hibernate";
        HandleLidSwitchExternalPower = "ignore";
        HandlePowerKey = "supend-then-hibernate";
      };
    };
}
