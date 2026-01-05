{ inputs, ... }:

{
  flake.modules.homeManager.gui =
    { pkgs, ... }:
    {
      home.packages = [
        (pkgs.writeShellApplication {
          name = "dmenu_tmux";

          text = ''
            selected="$(opd tmux list | dmenu -i -l 40)" || exit 0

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

          runtimeInputs = with pkgs; [
            alacritty
            dmenu
            fd
            inputs.opd-cli.packages.${pkgs.stdenv.hostPlatform.system}.default
          ];
        })
      ];
    };
}
