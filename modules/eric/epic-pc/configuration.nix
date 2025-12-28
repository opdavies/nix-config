{
  flake.modules.nixos."nixosConfigurations/epic-pc" =
    { pkgs, ... }:
    {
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

      services.openssh.enable = true;

      security.sudo.wheelNeedsPassword = false;
    };
}
