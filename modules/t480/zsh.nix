{ config, lib, ... }:

{
  flake.modules.nixos."nixosConfigurations/t480" = {
    home-manager.users.${config.flake.meta.owner.username} =
      hmArgs:
      let
        inherit (hmArgs.config) xdg;
      in
      {
        programs.zsh = {
          enable = true;

          shellAliases = {
            "edit-snippets" = "$EDITOR ${xdg.dataHome}/snippets.txt";
          };

          zsh-abbr.abbreviations =
            let
              inherit (xdg.userDirs) extraConfig;

              repos = [
                "git.oliverdavies.uk/opdavies/oliverdavies.uk/main"
                "git.oliverdavies.uk/opdavies/nix-config"
                "git.oliverdavies.uk/opdavies/dotfiles"
                "git.oliverdavies.uk/opdavies/z/main"
              ];
            in
            # Build a list of abbreviations, such as t1, t2, etc, for the above
            # repos, based on their positon in the list, to easily connect to
            # these "pinned" sessions.
            repos
            |> lib.lists.imap1 (
              i: repo: {
                name = "t${toString i}";
                value = "z tmux connect ${extraConfig.XDG_REPOS_DIR}/${repo}";
              }
            )
            |> builtins.listToAttrs;
        };
      };
  };
}
