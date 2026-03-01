{
  flake.homeModules.desktop = {
    programs.rofi = {
      enable = true;
      pass.enable = true;

      font = "JetBrainsMono Nerd Font Mono 10.0";
      theme = "Arc-Dark";
    };
  };
}
