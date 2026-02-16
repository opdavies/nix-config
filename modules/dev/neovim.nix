{ self, ... }:

{
  flake.homeModules.dev =
    { config, pkgs, ... }:
    {
      programs.neovim = {
        enable = true;

        defaultEditor = true;

        extraPackages = with pkgs; [ ripgrep ];

        initLua = ''
          require "opdavies"
        '';

        plugins = with pkgs.vimPlugins; [
          cmp-buffer
          cmp-nvim-lsp
          cmp-path
          cmp_luasnip
          gitsigns-nvim
          lazydev-nvim
          lspkind-nvim
          luasnip
          mini-nvim
          nvim-cmp
          nvim-lspconfig
          phpactor
          qmk-nvim
          telescope-fzf-native-nvim
          telescope-live-grep-args-nvim
          telescope-nvim
          vim-fugitive
          vim-sort-motion
          vimwiki

          (pkgs.stable.vimPlugins.nvim-treesitter.withPlugins (p: [
            p.bash
            p.comment
            p.css
            p.git_rebase
            p.gitcommit
            p.go
            p.html
            p.javascript
            p.jsdoc
            p.json
            p.lua
            p.markdown
            p.markdown_inline
            p.nix
            p.php
            p.phpdoc
            p.rst
            p.terraform
            p.toml
            p.tsx
            p.twig
            p.typescript
            p.xml
            p.yaml
          ]))
        ];
      };

      xdg.configFile."nvim" = {
        recursive = true;
        source = config.lib.file.mkOutOfStoreSymlink "${self}/config/neovim";
      };
    };
}
