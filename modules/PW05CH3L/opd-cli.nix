{ inputs, lib, ... }:

{
  flake.modules.nixos."nixosConfigurations/PW05CH3L" = {
    home-manager.users.${inputs.self.meta.owner.username} = {
      xdg.configFile."opd-cli/config.yaml".text = lib.generators.toYAML { } {
        tmux = {
          default_session.startup_command = "tmux-default-startup";

          directories = [
            { path = "~/Code"; }

            {
              path = "~/Code/onedomain";
              depth = 2;
            }

            {
              path = "/mnt/c/Users/OliverDavies/OneDrive - Transport for Wales";
              depth = 3;
            }

            {
              path = "/mnt/c/Users/OliverDavies/OneDrive - Transport for Wales/One Domain";
              depth = 2;
            }
          ];
        };
      };
    };
  };
}
