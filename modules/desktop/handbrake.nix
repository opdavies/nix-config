{
  flake.homeModules.gui =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.handbrake ];
    };
}
