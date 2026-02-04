{
  flake.nixosModules.wifi =
    { self, ... }:
    {
      age.secrets.wifi.file = "${self}/secrets/wifi.age";

      networking.networkmanager = {
        enable = true;

        wifi.powersave = true;
      };
    };
}
