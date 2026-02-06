{ lib, ... }:

{
  flake.homeModules.dev = {
    home.sessionVariables = {
      PATH = lib.concatStringsSep ":" [
        "$PATH"
        "$HOME/go/bin"
        "$HOME/Development/script"
      ];
    };
  };
}
