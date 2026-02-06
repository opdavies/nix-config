{
  flake.homeModules.gui =
    { pkgs, ... }:
    {
      programs.qutebrowser.package = pkgs.stable.qutebrowser;
    };
}
