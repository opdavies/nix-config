{
  flake.modules.nixos."nixosConfigurations/t480" = {
    networking.networkmanager.ensureProfiles.profiles =
      let
        mkOpenWiFi = ssid: {
          connection.id = "${ssid}";
          connection.type = "wifi";
          ipv4.method = "auto";
          ipv6.addr-gen-mode = "default";
          ipv6.method = "auto";
          wifi.mode = "infrastructure";
          wifi.ssid = "${ssid}";
        };

        mkWPA2WiFi =
          ssid: psk:
          (
            (mkOpenWiFi ssid)
            // {
              wifi-security = {
                auth-alg = "open";
                key-mgmt = "wpa-psk";
                psk = "${psk}";
              };
            }
          );
      in
      {
        "Davies3" = mkWPA2WiFi "Davies3" "$Davies3PSK";
        "DeskLodge Beacon Guest" = mkOpenWiFi "DeskLodge Beacon Guest";
        "Oliver's Galaxy A16" = mkWPA2WiFi "Oliver's Galaxy A16" "$OliversGalaxyA16PSK";
        "watershed_open" = mkOpenWiFi "watershed_open";
      };
  };
}
