{ lib, ... }:

{
  flake.modules.homeManager.dev = {
    home.sessionVariables = {
      PATH = lib.concatStringsSep ":" [
        "$PATH"
        "$HOME/go/bin"
        "$HOME/Development/script"
      ];
    };
  };
}
