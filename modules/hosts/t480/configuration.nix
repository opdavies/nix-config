{ config, ... }:

{
  flake.modules.nixos."nixosConfigurations/t480" =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        asunder
        blanket
      ];

      home-manager.users.${config.flake.meta.owner.username}.imports =
        with config.flake.modules.homeManager; [
          browser-firefox
          dev
        ];
    };
}
