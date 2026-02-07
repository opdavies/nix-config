{ inputs, ... }:
{
  imports = [
    inputs.treefmt-nix.flakeModule
  ];

  perSystem.treefmt = {
    flakeCheck = true;

    programs = {
      nixfmt.enable = true;

      shellcheck = {
        enable = true;

        excludes = [ ".envrc" ];
        includes = [ "bin/*" ];
      };

      stylua.enable = true;
      yamlfmt.enable = true;
    };
  };
}
