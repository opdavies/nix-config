{ config, ... }:

{
  flake.homeModules.gui = {
    programs.alacritty = {
      enable = true;

      settings = {
        colors = {
          primary = {
            background = "#000000";
            foreground = "#ffffff";
          };
        };

        font = {
          bold.family = config.flake.meta.theme.font.name;
          bold_italic.family = config.flake.meta.theme.font.name;
          normal.family = config.flake.meta.theme.font.name;
          italic.family = config.flake.meta.theme.font.name;

          size = 12.0;
        };

        window.padding = {
          x = 5;
          y = 5;
        };
      };
    };
  };
}
