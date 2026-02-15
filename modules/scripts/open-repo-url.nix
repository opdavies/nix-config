{ withSystem, ... }:

let
  name = "open-repo-url";
in
{
  perSystem =
    { pkgs, ... }:
    {
      packages.${name} = pkgs.writeShellApplication {
        inherit name;

        runtimeInputs = with pkgs; [
          coreutils
          git
          xdg-utils
        ];

        text = ''
          repo_url=$(git remote get-url origin | sed -E 's#(git|forgejo)@([A-Za-z0-9.-]+):#https://\2/#;s#.git$##')

          repo_url="''${repo_url//home02/git.oliverdavies.uk}"
          repo_url="''${repo_url//ssh.oliverdavies.uk/git.oliverdavies.uk}"

          xdg-open "$repo_url"
        '';
      };
    };

  flake.homeModules.base =
    { pkgs, ... }:
    {
      home.packages = [
        (withSystem pkgs.stdenv.hostPlatform.system (psArgs: psArgs.config.packages.${name}))
      ];
    };
}
