{ inputs, ... }:

{
  flake.modules.nixos.pc =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        (dmenu.overrideAttrs (_: {
          src = "${inputs.suckless}/dmenu";
        }))

        dmenu-bluetooth
        dunst
        networkmanager_dmenu
        poweralertd
        slock
        xdotool
      ];
    };
}
