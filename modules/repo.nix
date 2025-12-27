{ config, ... }:

let
  inherit (config.flake.meta.accounts) forgejo;

  defaultBranch = "main";
  flakeUri = "git+https://${forgejo.domain}/${owner}/${name}";
  forge = "forgejo";
  name = "nix-config";
  owner = forgejo.username;
in
{
  flake.meta.repo = {
    inherit
      defaultBranch
      flakeUri
      forge
      name
      owner
      ;
  };
}
