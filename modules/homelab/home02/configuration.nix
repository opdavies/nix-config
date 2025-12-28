{ lib, ... }:

{
  flake.modules.nixos."nixosConfigurations/home02" =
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

      boot.loader.efi.canTouchEfiVariables = true;
      boot.loader.systemd-boot.enable = true;

      networking.networkmanager.enable = true;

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

      services.fail2ban.enable = true;

      environment.systemPackages = with pkgs; [
        cryptsetup
      ];
    };
}
