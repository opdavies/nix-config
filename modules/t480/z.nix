{ lib, ... }:

{
  flake.modules.homeManager.base = {
    xdg.configFile."z/config.yaml".text = lib.generators.toYAML { } {
      tmux = {
        directories = [
          {
            path = "~/Repos/git.oliverdavies.uk";
            depth = 2;
          }

          { path = "~/Repos/git.oliverdavies.uk/opdavies/books"; }
          { path = "~/Repos/git.oliverdavies.uk/opdavies/dotfiles"; }
          { path = "~/Repos/git.oliverdavies.uk/opdavies/presentations"; }
          { path = "~/Repos/git.oliverdavies.uk/opdavies/z"; }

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
            name = "ssh";
            path = "/tmp";
            startup_command = "sshs";
          }

          {
            name = "website";
            path = "~/Repos/git.oliverdavies.uk/opdavies/oliverdavies.uk/hugo";
          }

          {
            name = "nix-config-update";
            path = "~/Repos/git.oliverdavies.uk/opdavies/nix-config";
            startup_command = "nix flake update --commit-lock-file && bin/apply local test && git push";
          }

          {
            name = "neovim-config";
            path = "~/Repos/git.oliverdavies.uk/opdavies/dotfiles/neovim";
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
            name = "z-config";
            path = "~/.config/z";
            startup_command = "nvim config.yaml";
          }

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
        ];
      };
    };
  };
}
