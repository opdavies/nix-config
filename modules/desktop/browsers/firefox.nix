{
  flake.modules.homeManager.browser-firefox =
    { pkgs, ... }:
    {
      programs.firefox = {
        enable = true;

        languagePacks = [ "en-GB" ];

        profiles.default = {
          extensions.packages = with pkgs.nur.repos.rycee.firefox-addons; [
            awesome-rss
            bitwarden
            darkreader
            tree-style-tab
            ublock-origin
            videospeed
            vimium
            web-developer
          ];

          preConfig = builtins.readFile "${pkgs.arkenfox-userjs}/user.js";

          search = {
            default = "ddg";
            force = true;
            privateDefault = "ddg";
          };

          settings = {
            "browser.search.isUS" = false;
            "browser.search.region" = "GB";
            "distribution.searchplugins.defaultLocale" = "en-GB";
            "general.useragent.locale" = "en-GB";
            "intl.accept_languages" = "en-GB, en";
            "intl.regional_prefs.use_os_locales" = true;
            "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;
          };
        };
      };
    };
}
