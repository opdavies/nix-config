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
          inputs.z.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];

        text = ''
          selected="$(z tmux list | fzf)"

          [[ -n $selected ]] && z tmux connect "$selected"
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
