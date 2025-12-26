{ inputs, ... }:

{
  flake.modules.homeManager.dev =
    { config, pkgs, ... }:
    {
      programs.neovim = {
        enable = true;

        defaultEditor = true;

        extraLuaConfig = ''
          require "opdavies"
        '';

        extraPackages = with pkgs; [ ripgrep ];

        plugins = with pkgs.vimPlugins; [
          cmp-buffer
          cmp-nvim-lsp
          cmp-path
          gitsigns-nvim
          lazydev-nvim
          lspkind-nvim
          nvim-cmp
          nvim-lspconfig
          phpactor
          telescope-nvim
          telescope-fzf-native-nvim
          vimwiki

          (nvim-treesitter.withPlugins (p: [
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
        source = config.lib.file.mkOutOfStoreSymlink "${inputs.dotfiles}/neovim";
      };
    };
}
