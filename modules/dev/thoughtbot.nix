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

            runtimeInputs = with pkgs; [ lsof ];
          })

          (mkThoughtbotScript {
            name = "whats-in-port";

            runtimeInputs = with pkgs; [ lsof ];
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
