{
  flake.modules.homeManager.base.programs.starship.settings.nix_shell = {
    format = "in [$symbol$state(\($name\))]($style) ";
    impure_msg = "";
    pure_msg = "";
    symbol = "nix ";
  };
}
