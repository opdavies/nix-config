{
  flake.modules.nixos.pc =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        (dmenu.override {
          patches = [
            ./dmenu-center-noop.patch
          ];
        })

        dmenu-bluetooth
        dunst
        networkmanager_dmenu
        poweralertd
        slock
        xdotool
        xwallpaper
      ];
    };
}
