{ lib, self, ... }:

{
  flake = {
    nixosModules.gui =
      { pkgs, ... }:
      {
        services = {
          xserver.windowManager.i3 = {
            enable = true;

            extraPackages = with pkgs; [
              # i3status
              i3blocks
              i3lock
            ];
          };
        };
      };

    homeModules.gui =
      { config, pkgs, ... }:
      {
        programs.i3status = {
          enable = true;

          general.colors = false;

          modules = {
            "battery all".settings.last_full_capacity = true;

            "tztime local".settings.format = "%d-%m-%Y %H:%M:%S";
            cpu_temperature.enable = false;
            ipv6.enable = false;
            load.enable = false;
          };
        };

        xsession.windowManager.i3 = {
          enable = true;

          config = {
            bars = [
              {
                position = "bottom";
                statusCommand = "${pkgs.i3status}/bin/i3status";
                trayOutput = "none";
              }
            ];

            defaultWorkspace = "workspace number 1";

            gaps = {
              smartBorders = "on";
              smartGaps = true;
            };

            keybindings =
              let
                inherit (lib) getExe;

                modifier = config.xsession.windowManager.i3.config.modifier;
              in
              lib.mkOptionDefault {
                "${modifier}+Return" = "exec ${getExe pkgs.alacritty}";
                "${modifier}+Shift+i" = "exec ${getExe self.packages.${pkgs.system}.rofi-snippets}";
                "${modifier}+Shift+p" = "exec ${getExe pkgs.rofi-pass}";
                "${modifier}+Shift+q" = "kill";
                "${modifier}+d" = "exec ${getExe pkgs.rofi} -show drun";
              };

            modifier = "Mod4";

            terminal = "alacritty";
          };
        };

        home.packages = [
          (pkgs.stdenv.mkDerivation rec {
            pname = "i3-battery-popup";
            version = "1.1.1";

            src = pkgs.fetchFromGitHub {
              owner = "rjekker";
              repo = "${pname}";
              rev = "v${version}";
              sha256 = "s6jZCkB0Z8dtnBG2p1NJIUY1fV4urEp4w6wFzxFNlqg=";
            };

            buildInputs = with pkgs; [
              bash
              libnotify
            ];

            installPhase = ''
              mkdir -p $out/bin
              cp $src/i3-battery-popup $out/bin/i3-battery-popup
              chmod +x $out/bin/i3-battery-popup
            '';
          })
        ];
      };
  };
}
