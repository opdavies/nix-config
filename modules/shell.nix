{
  flake.nixosModules.base =
    { pkgs, ... }:
    {
      programs.zsh.enable = true;

      users.defaultUserShell = pkgs.zsh;
    };
}
