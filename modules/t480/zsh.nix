{ config, ... }:

{
  flake.modules.nixos."nixosConfigurations/t480" = {
    home-manager.users.${config.flake.meta.owner.username} = hmArgs: {
      programs.zsh = {
        enable = true;

        shellAliases = {
          "edit-snippets" = "$EDITOR ${hmArgs.config.xdg.dataHome}/snippets.txt";
        };
      };
    };
  };
}
