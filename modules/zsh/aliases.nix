{
  flake.modules.homeManager.base =
    { config, ... }:
    {
      programs.zsh.shellAliases = {
        "$" = "";
        "-" = "cd -";
        ".." = "cd ..";
        "..." = "cd ../..";
        "...." = "cd ../../..";
        "....." = "cd ../../../..";
        build = "z build";
        chmox = "chmod +x";
        restart-dwmblocks = "pkill -9 dwmblocks && dwmblocks &";
        run = "./run";
        tag = "tag-release";
        todo = "z todo";
        todo-add = " echo \"$@\" >> \"$XDG_DOCUMENTS_DIR/notes/todo.adoc\"";
        vss = "LC_ALL=C sort --unique ${config.xdg.userDirs.extraConfig.XDG_REPOS_DIR}/nixos-config/modules/home-manager/cli/neovim/config/spell/en.utf-8.adddotfiles/nvim/spell/en.utf-8.add --output ${config.xdg.userDirs.extraConfig.XDG_REPOS_DIR}/nixos-config/modules/home-manager/cli/neovim/config/spell/en.utf-8.add";
        wt = "git worktree";
        zet = "z zet";
      };
    };
}
