{ inputs, ... }:

{
  flake.homeModules.dev =
    { pkgs, ... }:
    let
      mkScript =
        {
          excludeShellChecks ? [ ],
          name,
          runtimeInputs ? [ ],
        }:

        pkgs.writeShellApplication {
          inherit excludeShellChecks name runtimeInputs;

          text = builtins.readFile "${inputs.thoughtbot-dotfiles}/bin/${name}";
        };

      scripts = [
        {
          name = "clear-port";
          runtimeInputs = [ pkgs.lsof ];
          excludeShellChecks = [ "SC2181" ];
        }

        {
          name = "git-ca";
          runtimeInputs = [ pkgs.git ];
        }

        {
          name = "git-current-branch";
          runtimeInputs = [ pkgs.git ];
        }

        {
          name = "git-trust-bin";
          runtimeInputs = [ pkgs.git ];
        }

        {
          name = "git-up";
          runtimeInputs = [ pkgs.git ];
        }

        {
          name = "replace";
          runtimeInputs = [ pkgs.ripgrep ];
        }

        {
          name = "whats-in-port";
          runtimeInputs = [ pkgs.lsof ];
        }
      ];
    in
    {
      home.packages = scripts |> map mkScript;

      programs.zsh.siteFunctions =
        let
          inherit (builtins) readFile replaceStrings;
        in
        {
          # Add `mcd` script but rename it to `mkcd` to avoid conflicts.
          mkcd =
            "${inputs.thoughtbot-dotfiles}/zsh/functions/mcd"
            |> readFile
            |> replaceStrings [ "function mcd()" "mcd()" ] [ "function mkcd()" "mkcd()" ];
        };
    };
}
