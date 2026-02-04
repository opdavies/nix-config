{
  flake.nixosModules.cinnamon-desktop = {
    services.xserver = {
      enable = true;

      desktopManager.cinnamon.enable = true;
    };
  };
}
