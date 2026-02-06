{
  flake.homeModules.dev =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.tmux ];
    };
}
