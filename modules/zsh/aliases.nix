{ lib, ... }:

{
  flake.modules.homeManager.base =
    { config, pkgs, ... }:
    {
      programs.zsh.shellAliases =
        let
          inherit (config.xdg.userDirs) documents extraConfig;
          inherit (extraConfig) XDG_REPOS_DIR;
          inherit (lib) getExe;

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
          cal = "cal --three";
          cat = "${getExe pkgs.bat} --plain --wrap character";
          chmox = "chmod +x";
          grep = "grep --exclude-dir .git";
          l = "${getExe pkgs.eza} -al";
          laptop-checklist = "$EDITOR ${notes}/laptop-checklist.txt";
          laptops = "$EDITOR ${notes}/laptops.txt";
          path = "echo $PATH | ${pkgs.coreutils}/bin/tr \":\" \"\\n\"";
          restart-dwmblocks = "pkill -9 dwmblocks && dwmblocks &";
          run = "./run";
          tag = "tag-release";
          todo = "z todo";
          todo-add = " echo \"$@\" >> \"${notes}/todo.adoc\"";
          ttyper = "${pkgs.ttyper}/bin/ttyper --language english1000 --words 50";
          vss = "LC_ALL=C sort --unique ${XDG_REPOS_DIR}/nixos-config/modules/home-manager/cli/neovim/config/spell/en.utf-8.adddotfiles/nvim/spell/en.utf-8.add --output ${config.xdg.userDirs.extraConfig.XDG_REPOS_DIR}/nixos-config/modules/home-manager/cli/neovim/config/spell/en.utf-8.add";
          watchexec = "${getExe pkgs.watchexec} --clear";
          wt = "git worktree";
          zet = "z zet";
        };
    };
}
