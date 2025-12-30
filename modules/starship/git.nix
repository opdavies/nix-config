{
  flake.modules.homeManager.base.programs.starship.settings = {
    git_branch = {
      ignore_branches = [ "main" ];
      symbol = "";
    };

    git_commit.tag_symbol = "";

    git_status = {
      ahead = ">";
      behind = "<";
      deleted = "x";
      diverged = "<>";
      renamed = "r";
    };
  };
}
