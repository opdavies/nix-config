{ inputs, withSystem, ... }:

let
  name = "ppp";
in
{
  perSystem =
    { pkgs, ... }:
    {
      packages.${name} = pkgs.writeShellApplication {
        inherit name;

        runtimeInputs = with pkgs; [ coreutils ];

        text = builtins.readFile "${inputs.rwxrob-dot}/scripts/${name}";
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
