{
  flake.modules.nixvim.custom.plugins.vimwiki = {
    enable = true;

    settings = {
      global_ext = 0;

      list = [
        {
          ext = ".md";
          path  = "~/Nextcloud/Notes";
          syntax = "markdown";
        }
      ];
    };
  };
}
