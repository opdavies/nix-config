{
  flake.modules.homeManager.dev =
    { pkgs, ... }:
    {
      programs.tmux.plugins = with pkgs.tmuxPlugins; [ yank ];
    };
}
