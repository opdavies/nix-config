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
          fzf
          inputs.z.packages.${pkgs.system}.default
        ];

        text = ''
          selected="$(z tmux session list | fzf)"

          [[ -n $selected ]] && z tmux session connect "$selected"
        '';
      };
    };

  flake.modules.homeManager.base =
    { pkgs, ... }:
    {
      home.packages = [
        (withSystem pkgs.system (psArgs: psArgs.config.packages.${name}))
      ];
    };
}
