{ lib, ... }:

{
  flake.modules.homeManager.base =
    { config, pkgs, ... }:
    {
      programs.zsh.shellAliases =
        let
          inherit (config.xdg.userDirs) documents;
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
          tag = "tag-release";
          today = "opd todos today";
          tomorrow = "opd todos tomorrow";
          ttyper = "${pkgs.ttyper}/bin/ttyper --language english1000 --words 50";
          watchexec = "${getExe pkgs.watchexec} --clear";
          wt = "git worktree";
          yesterday = "opd todos yesterday";
          zet = "z zet";
        };
    };
}
