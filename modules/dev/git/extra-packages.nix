{
  flake.modules.homeManager.dev =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        git-exclude
        git-extras
        git-graph
        git-trim
        stable.git-instafix
      ];
    };
}
