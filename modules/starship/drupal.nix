{
  flake.modules.homeManager.base.programs.starship.settings.custom.drupal = {
    command = "z scripts get-drupal-version | cut -d. -f1,2";
    detect_files = [
      "core/lib/Drupal.php"
      "docroot/core/lib/Drupal.php"
      "web/core/lib/Drupal.php"
    ];
    format = "on [$symbol($output )]($style)";
    style = "bold fg:blue";
    symbol = "drupal ";
  };
}
