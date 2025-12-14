{ inputs, ... }:

{
  flake.modules.nixos."nixosConfigurations/epic-pc" =
    { pkgs, stateVersion, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        cinnamon-desktop
        users-eric
      ];

      nix.settings = {
        auto-optimise-store = true;

        experimental-features = [
          "nix-command"
          "flakes"
        ];

        warn-dirty = false;
      };

      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;

      networking.hostName = "epic-pc";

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

      services.printing.enable = true;

      services.pulseaudio.enable = false;
      security.rtkit.enable = true;

      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
      };

      users.users.opdavies = {
        isNormalUser = true;
        description = "Oliver Davies";
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
      };

      programs.direnv.enable = true;
      programs.direnv.enableBashIntegration = true;
      programs.direnv.nix-direnv.enable = true;
      programs.direnv.silent = true;

      # TODO: add bookmark for Jellyfin.
      programs.firefox.enable = true;

      environment.systemPackages = with pkgs; [
        asunder
        gimp3
        gnome-software
        libreoffice
        mpv
        rhythmbox
        vlc
        vscodium
      ];

      services.flatpak.enable = true;

      services.openssh.enable = true;

      security.sudo.wheelNeedsPassword = false;

      system.stateVersion = stateVersion;
    };
}
