{
  flake.homeModules.gui =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [ zeroad ];
    };
}
