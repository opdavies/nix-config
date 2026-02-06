{
  flake.homeModules.gui =
    { pkgs, ... }:
    {
      gtk.theme = {
        name = "Arc-Dark";
        package = pkgs.arc-theme;
      };
    };
}
