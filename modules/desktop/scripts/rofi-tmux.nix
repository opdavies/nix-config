{ inputs, withSystem, ... }:

let
  name = "rofi-tmux";
in
{
  perSystem =
    { pkgs, ... }:
    {
      packages.${name} = pkgs.writeShellApplication {
        inherit name;

        runtimeInputs = with pkgs; [
          alacritty
          fd
          inputs.opd-cli.packages.${pkgs.stdenv.hostPlatform.system}.default
          rofi
          tmux
        ];

        text = ''
          selected="$(opd tmux list | rofi -dmenu -i)" || exit 0

          if tmux list-sessions >/dev/null 2>&1; then
            if pgrep -x alacritty >/dev/null; then
              opd tmux connect "$selected"

              exit 0
            fi
          fi

          pkill -x alacritty 2>/dev/null || true
          sleep 0.1

          exec alacritty -e opd tmux connect "$selected"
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
