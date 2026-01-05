{ inputs, ... }:

{
  flake.modules.homeManager.base =
    { config, pkgs, ... }:
    {
      home.packages = [
        inputs.opd-cli.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];

      home.sessionVariables = {
        ZET_DIRECTORY = "${config.home.sessionVariables.NOTES_DIRECTORY}/zet";
      };
    };
}
