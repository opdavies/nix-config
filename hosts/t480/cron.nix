{ pkgs, ... }:

{
  services.cron = {
    enable = true;

    systemCronJobs = [
      "*/15 * * * * opdavies ${pkgs.imapfilter}/bin/imapfilter -c ~/Repos/code.oliverdavies.uk/opdavies/email-filters/config.lua"
      "0 8,20 * * * opdavies ${pkgs.isync}/bin/mbsync -a"
    ];
  };
}
