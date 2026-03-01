{ config, ... }:

{
  flake.homeModules.desktop = {
    programs.rofi = {
      enable = true;
      pass.enable = true;

      font = "${config.flake.meta.theme.font.name} 10.0";
      theme = "Arc-Dark";
    };
  };
}
