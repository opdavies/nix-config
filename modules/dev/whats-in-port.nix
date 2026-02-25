{ inputs, ... }:

{
  flake.homeModules.base =
    { pkgs, ... }:
    {
      home.packages =
        let
          name = "whats-in-port";
        in
        [
          (pkgs.writeShellApplication {
            inherit name;

            runtimeInputs = with pkgs; [ lsof ];

            text = builtins.readFile "${inputs.thoughtbot-dotfiles}/bin/${name}";
          })
        ];
    };
}
