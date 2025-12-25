{ inputs, ... }:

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

          preConfig = builtins.readFile "${inputs.betterfox}/user.js";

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

            # PREF: disable the Firefox View tour from popping up.
            "browser.firefox-view.feature-tour" = "{\"screen\":\"\",\"complete\":true}";

            # PREF: disable Firefox Sync.
            "identity.fxaccounts.enabled" = false;
            # PREF: allow websites to ask you to receive site notifications
            "permissions.default.desktop-notification" = 0;

            # PREF: allow websites to ask you for your location
            "permissions.default.geo" = 0;

            # PREF: delete cookies, cache, and site data on shutdown.
            "privacy.clearOnShutdown_v2.browsingHistoryAndDownloads" = false; # Browsing & download history.
            "privacy.clearOnShutdown_v2.cache" = true; # Temporary cached files and pages.
            "privacy.clearOnShutdown_v2.cookiesAndStorage" = true; # Cookies and site data.
            "privacy.clearOnShutdown_v2.formdata" = true; # Saved form info
            "privacy.sanitize.sanitizeOnShutdown" = true;
          };
        };
      };
    };
}
