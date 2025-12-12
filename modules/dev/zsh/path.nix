{ lib, ... }:

{
  flake.modules.homeManager.dev = {
    home.sessionVariables = {
      PATH = lib.concatStringsSep ":" [
        "$PATH"
        "$HOME/go/bin"
        "$HOME/tmp/bin"

        # mkdir .safe in the root of trusted repositories.
        ".safe/../../bin"
        ".safe/../../node_modules/.bin"
        ".safe/../../result/bin"
        ".safe/../../vendor/bin"
      ];
    };
  };
}
