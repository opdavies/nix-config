{ config, lib, ... }:

{
  flake.modules.nixos."nixosConfigurations/t480" = {
    home-manager.users.${config.flake.meta.owner.username}.xdg.configFile."opd-cli/config.yaml".text =
      lib.generators.toYAML { }
        {
          tmux = {
            directories = [
              {
                path = "~/Repos/git.oliverdavies.uk";
                depth = 2;
              }

              { path = "~/Repos/git.oliverdavies.uk/opdavies/books"; }
              { path = "~/Repos/git.oliverdavies.uk/opdavies/dotfiles"; }
              { path = "~/Repos/git.oliverdavies.uk/opdavies/nix-config"; }
              { path = "~/Repos/git.oliverdavies.uk/opdavies/opd"; }
              { path = "~/Repos/git.oliverdavies.uk/opdavies/presentations"; }

              {
                path = "~/Repos/github.com";
                depth = 2;
              }

              { path = "~/Documents"; }
              { path = "~/Documents/notes"; }

              { path = "~/Nextcloud/Notes"; }
              {
                path = "~/Nextcloud/Notes/JD";
                depth = 2;
              }
            ];

            default_session.startup_command = "tmux-default-startup";

            sessions = [
              {
                name = "glove80-config";
                path = "~/Repos/git.oliverdavies.uk/opdavies/glove80-zmk-config";
                startup_command = "nvim config/glove80.keymap";
              }

              {
                name = "kanata-test";
                path = "~/tmp/kanata";
                startup_command = ''
                  sudo systemctl stop kanata-default \
                    && tmux split-pane -v -p 30 \
                    && tmux send-keys -t :.bottom ./start C-m \
                    && tmux select-pane -t :.top \
                    && nvim kanata.txt
                '';
              }

              {
                name = "neovim-config";
                path = "~/Repos/git.oliverdavies.uk/opdavies/dotfiles/neovim";
              }

              {
                name = "nix-config-update";
                path = "~/Repos/git.oliverdavies.uk/opdavies/nix-config";
                startup_command = "nix flake update --commit-lock-file && bin/apply local test && git push";
              }

              {
                name = "ssh";
                path = "/tmp";
                startup_command = "sshs";
              }

              {
                name = "tmux-config";
                path = "~/Repos/git.oliverdavies.uk/opdavies/dotfiles/tmux";
                startup_command = "nvim tmux.conf";
              }

              {
                name = "todo";
                path = "~";
                startup_command = "z todo";
              }

              {
                name = "website";
                path = "~/Repos/git.oliverdavies.uk/opdavies/oliverdavies.uk/main";
              }
            ];
          };
        };
  };
}
