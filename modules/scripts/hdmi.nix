{ withSystem, ... }:

let
  name = "hdmi";
in
{
  perSystem =
    { lib, pkgs, ... }:
    {
      packages.${name} = pkgs.writeScriptBin "hdmi" ''
        ${lib.getExe pkgs.xrandr} \
          --output eDP-1 --off \
          --output HDMI-2 --mode 1600x900
      '';
    };

  flake.modules.homeManager.gui =
    { pkgs, ... }:
    {
      home.packages = [
        (withSystem pkgs.stdenv.hostPlatform.system (psArgs: psArgs.config.packages.${name}))
      ];
    };
}
