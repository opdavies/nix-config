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
          bold.family = "JetBrainsMono Nerd Font Mono";
          bold_italic.family = "JetBrainsMono Nerd Font Mono";
          normal.family = "JetBrainsMono Nerd Font Mono";
          italic.family = "JetBrainsMono Nerd Font Mono";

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
