{ inputs, ... }:

{
  flake.homeModules.base =
    { pkgs, ... }:
    {
      home.packages =
        let
          name = "clear-port";
        in
        [
          (pkgs.writeShellApplication {
            inherit name;

            excludeShellChecks = [ "SC2181" ];

            runtimeInputs = with pkgs; [ lsof ];

            text = builtins.readFile "${inputs.thoughtbot-dotfiles}/bin/${name}";
          })
        ];
    };
}
