{ inputs, withSystem, ... }:

let
  name = "start-tmux";
in
{
  perSystem =
    { pkgs, ... }:
    {
      packages.${name} = pkgs.writeShellApplication {
        inherit name;

        runtimeInputs = with pkgs; [
          fd
          fzf
          inputs.opd-cli.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];

        text = ''
          if [[ -n "''${1:-}" ]]; then
            opd tmux connect "$1"

            exit "$?"
          fi

          selected="$(opd tmux list | fzf)"

          [[ -n $selected ]] && opd tmux connect "$selected"
        '';
      };
    };

  flake.modules.homeManager.base =
    { pkgs, ... }:
    {
      home.packages = [
        (withSystem pkgs.stdenv.hostPlatform.system (psArgs: psArgs.config.packages.${name}))
      ];
    };
}
