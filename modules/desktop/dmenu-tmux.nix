{ inputs, ... }:

{
  flake.modules.homeManager.gui =
    { pkgs, ... }:
    {
      home.packages = [
        (pkgs.writeShellApplication {
          name = "dmenu_tmux";

          text = ''
            selected="$(z tmux list | dmenu -i -l 40)" || exit 0

            if tmux list-sessions >/dev/null 2>&1; then
              if pgrep -x alacritty >/dev/null; then
                z tmux connect "$selected"

                exit 0
              fi
            fi

            pkill -x alacritty 2>/dev/null || true
            sleep 0.1

            exec alacritty -e z tmux connect "$selected"
          '';

          runtimeInputs = with pkgs; [
            alacritty
            dmenu
            fd
            inputs.z.packages.${pkgs.stdenv.hostPlatform.system}.default
          ];
        })
      ];
    };
}
