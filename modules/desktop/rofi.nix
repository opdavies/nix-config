{
  flake.homeModules.desktop = {
    programs.rofi = {
      enable = true;
      pass.enable = true;

      theme = "Arc-Dark";
    };
  };
}
