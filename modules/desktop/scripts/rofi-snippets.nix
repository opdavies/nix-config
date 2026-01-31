{ withSystem, ... }:

let
  name = "rofi-snippets";
in
{
  perSystem =
    { pkgs, ... }:
    {
      packages.${name} = pkgs.writeShellApplication {
        inherit name;

        runtimeInputs = with pkgs; [
          rofi
          xdotool
        ];

        text = ''
          xdotool type \
            "$(cat ~/.local/share/snippets.txt \
              | grep -v '^#' \
              | grep -v '^$' \
              | sort \
              | rofi -dmenu -i -l 10 | cut -d' ' -f1)"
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
