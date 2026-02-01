{ withSystem, ... }:

let
  name = "rofi-mpv";
in
{
  perSystem =
    { pkgs, ... }:
    {
      packages.${name} = pkgs.writeShellApplication {
        inherit name;

        runtimeInputs = with pkgs; [
          mpv
          rofi
        ];

        text = ''
          selected="$(find "$HOME/Videos" -type f | sort | rofi -dmenu -i -l 15)"

          if [[ -n "$selected" ]]; then
            mpv --fs --speed=1.5 "$selected" >/dev/null 2>&1
          fi
        '';
      };
    };

  flake.modules.homeManager.desktop =
    { pkgs, ... }:
    {
      home.packages = [
        (withSystem pkgs.stdenv.hostPlatform.system (psArgs: psArgs.config.packages.${name}))
      ];
    };
}
