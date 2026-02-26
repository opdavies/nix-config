{ inputs, ... }:

{
  flake.homeModules.dev =
    { pkgs, ... }:
    {
      home.packages =
        let
          mkThoughtbotScript =
            {
              excludeShellChecks ? [ ],
              name,
              runtimeInputs ? [ ],
            }:

            pkgs.writeShellApplication {
              inherit excludeShellChecks name runtimeInputs;

              text = builtins.readFile "${inputs.thoughtbot-dotfiles}/bin/${name}";
            };
        in
        [
          (mkThoughtbotScript {
            name = "clear-port";

            excludeShellChecks = [ "SC2181" ];

            runtimeInputs = [ pkgs.lsof ];
          })

          (mkThoughtbotScript {
            name = "git-ca";

            runtimeInputs = [ pkgs.git ];
          })

          (mkThoughtbotScript {
            name = "git-current-branch";

            runtimeInputs = [ pkgs.git ];
          })

          (mkThoughtbotScript {
            name = "git-trust-bin";

            runtimeInputs = [ pkgs.git ];
          })

          (mkThoughtbotScript {
            name = "git-up";

            runtimeInputs = [ pkgs.git ];
          })

          (mkThoughtbotScript {
            name = "replace";

            runtimeInputs = [ pkgs.ripgrep ];
          })

          (mkThoughtbotScript {
            name = "whats-in-port";

            runtimeInputs = [ pkgs.lsof ];
          })
        ];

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
