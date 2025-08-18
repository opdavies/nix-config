{
  flake.modules.homeManager.base =
    { pkgs, ... }:
    {
      home.packages = [
        (pkgs.writeShellApplication {
          name = "git-save";

          runtimeInputs = with pkgs; [ git ];

          text = ''
            git status
            git add .
            git commit -s -m "Automated commit"
            git push
          '';
        })
      ];
    };
}
