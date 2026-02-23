[
  {
    name = "glove80-config";
    path = "~/Repos/git.oliverdavies.uk/opdavies/glove80-zmk-config";
    startup_command = "nvim config/glove80.keymap";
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
    path = "~/Nextcloud/Notes";
    startup_command = "nvim +'normal Gzz' todo.txt";
  }

  {
    name = "website";
    path = "~/Repos/git.oliverdavies.uk/opdavies/oliverdavies.uk/main";
  }
]
