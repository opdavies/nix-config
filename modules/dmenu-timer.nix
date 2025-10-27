{ inputs, ... }:

{
  flake.modules.homeManager.gui =
    { pkgs, ... }:
    {
      home.packages = [
        (pkgs.stdenv.mkDerivation rec {
          pname = "dmenu_timer";
          version = "unstable";

          src = inputs.bop-scripts;

          dontUnpack = true;

          buildInputs = with pkgs; [ dmenu ];

          installPhase = ''
            mkdir -p $out/bin
            cp $src/statusbar/timer $out/bin/${pname}
            chmod +x $out/bin/${pname}
          '';
        })
      ];
    };
}
