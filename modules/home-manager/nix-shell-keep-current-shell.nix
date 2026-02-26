{ lib, ... }:

{
  flake.homeModules.base =
    { pkgs, ... }:
    {
      programs.zsh.shellAliases.nix-shell = "nix-shell --run ${lib.getExe pkgs.zsh}";
    };
}
