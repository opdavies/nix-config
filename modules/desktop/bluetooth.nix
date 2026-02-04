{
  flake.nixosModules.desktop = {
    hardware.bluetooth.enable = true;

    services.blueman.enable = true;
  };
}
