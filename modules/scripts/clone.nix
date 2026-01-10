{ withSystem, ... }:

{
  perSystem =
    { pkgs, ... }:
    {
      packages.clone = pkgs.writeShellApplication {
        name = "clone";

        runtimeInputs = with pkgs; [
          git
        ];

        text = ''
          repo_url="$1"
          repo_url="''${repo_url%.git}"

          # Expand `github:` to the full URL, similar to Nix.
          # TODO: add `gitlab` and `forgejo`.
          repo_url="''${repo_url/github:/https:\/\/github.com\/}"

          if [[ "$repo_url" =~ ^(git@|https://|ssh://forgejo@)?([^:/]+)[:/](.*)/(.*)$ ]]; then
            domain="''${BASH_REMATCH[2]}"

            if [[ "$domain" == "forgejo@home02" ]]; then
              domain="git.oliverdavies.uk"
            elif [[ "$domain" == "ssh.oliverdavies.uk" ]]; then
              domain="git.oliverdavies.uk"
            fi

            user="''${BASH_REMATCH[3]}"
            name="''${BASH_REMATCH[4]}"

            user_path="$XDG_REPOS_DIR/$domain/$user"
            repo_path="$user_path/$name"

            if [[ -d $repo_path ]]; then
              start-tmux "$repo_path"
              exit 0
            fi

            mkdir -pv "$repo_path"

            cd "$repo_path"

            git clone --bare "$repo_url" .git

            start-tmux "$repo_path"
          else
            exit 1
          fi
        '';
      };
    };

  flake.modules.homeManager.base =
    { pkgs, ... }:
    {
      home.packages = [
        (withSystem pkgs.stdenv.hostPlatform.system (psArgs: psArgs.config.packages.clone))
      ];
    };
}
