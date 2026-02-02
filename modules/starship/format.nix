{ lib, ... }:

{
  # https://starship.rs/config/#prompt
  flake.modules.homeManager.base.programs.starship.settings.format = lib.concatStringsSep "" [
    "$hostname"
    "$directory"
    "\${custom.drupal}"
    "$php"
    "$nodejs"
    "$golang"
    "$terraform"
    "$nix_shell"
    "$direnv"
    "\${custom.mob}"
    "$lua"
    "$status"
    "$vcsh"
    "$git_branch"
    "$git_status"
    "$git_metrics"
    "$character"
  ];
}
