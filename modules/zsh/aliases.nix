{
  flake.modules.homeManager.base =
    { config, ... }:
    {
      programs.zsh.shellAliases =
        let
          inherit (config.xdg.userDirs) documents extraConfig;
          inherit (extraConfig) XDG_REPOS_DIR;

          notes = "${documents}/notes";
        in
        {
          "$" = "";
          "-" = "cd -";
          ".." = "cd ..";
          "..." = "cd ../..";
          "...." = "cd ../../..";
          "....." = "cd ../../../..";
          build = "z build";
          cal="cal --three";
          chmox = "chmod +x";
          laptops = "$EDITOR ${notes}/laptops.txt";
          laptop-checklist = "$EDITOR ${notes}/laptop-checklist.txt";
          restart-dwmblocks = "pkill -9 dwmblocks && dwmblocks &";
          run = "./run";
          tag = "tag-release";
          todo = "z todo";
          todo-add = " echo \"$@\" >> \"${notes}/todo.adoc\"";
          vss = "LC_ALL=C sort --unique ${XDG_REPOS_DIR}/nixos-config/modules/home-manager/cli/neovim/config/spell/en.utf-8.adddotfiles/nvim/spell/en.utf-8.add --output ${config.xdg.userDirs.extraConfig.XDG_REPOS_DIR}/nixos-config/modules/home-manager/cli/neovim/config/spell/en.utf-8.add";
          wt = "git worktree";
          zet = "z zet";
        };
    };
}
