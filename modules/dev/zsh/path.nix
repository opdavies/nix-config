{ lib, ... }:

{
  flake.modules.homeManager.dev = {
    home.sessionVariables = {
      PATH = lib.concatStringsSep ":" [
        "$PATH"
        "$HOME/go/bin"
        "$HOME/tmp/bin"

        # mkdir .git/safe in the root of repositories you trust.
        ".git/safe/../../bin"
        ".git/safe/../../node_modules/.bin"
        ".git/safe/../../result/bin"
        ".git/safe/../../vendor/bin"
      ];
    };
  };
}
