{
  flake.modules.nixos.cinnamon-desktop = {
    services.xserver = {
      enable = true;

      desktopManager.cinnamon.enable = true;
    };
  };
}
