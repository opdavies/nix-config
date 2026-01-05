{ config, lib, ... }:

{
  flake.modules.nixos."nixosConfigurations/t480" = {
    home-manager.users.${config.flake.meta.owner.username}.xdg.configFile."opd-cli/config.yaml".text =
      lib.generators.toYAML { }
        {
          tmux = {
            directories = import ./_directories.nix;

            default_session.startup_command = "tmux-default-startup";

            sessions = import ./_sessions.nix;
          };
        };
  };
}
