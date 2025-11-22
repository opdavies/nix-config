{ inputs, ... }:

{
  flake.modules.nixos."nixosConfigurations/lemp11" =
    { pkgs, stateVersion, ... }:
    {
      imports = with inputs.self.modules.nixos; [
        cinnamon-desktop
      ];

      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;

      boot.kernelModules = [ "sg" ];

      networking.hostName = "lemp11";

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
          "cdrom"
          "networkmanager"
          "wheel"
        ];
      };

      programs.firefox.enable = true;

      nixpkgs.config.allowUnfree = true;

      services.openssh.enable = true;

      security.sudo.wheelNeedsPassword = false;

      environment.systemPackages = with pkgs; [
        asunder
        handbrake
        makemkv
        mpv
        ranger
        vim
      ];

      system.stateVersion = stateVersion;
    };
}
