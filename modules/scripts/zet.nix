{ inputs, withSystem, ... }:

let
  name = "zet";
in
{
  perSystem =
    { pkgs, ... }:
    {
      packages.${name} = pkgs.buildGoModule {
        inherit name;

        runtimeInputs = with pkgs; [
          git
        ];

        src = inputs.zet;

        vendorHash = "sha256-pprnK2JKmPuR3Q+F8+vMDEdowlb3oX4BOOzW8NGOqgs=";

        postInstall = ''
          mv $out/bin/cmd-${name} $out/bin/${name}
        '';
      };
    };

  flake.modules.homeManager.base =
    { config, pkgs, ... }:
    {
      home.packages = [
        (withSystem pkgs.system (psArgs: psArgs.config.packages.${name}))
      ];

      home.sessionVariables = {
        ZET_DIRECTORY = "${config.home.sessionVariables.NOTES_DIRECTORY}/${name}";
      };
    };
}
