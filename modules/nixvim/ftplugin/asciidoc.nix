{ lib, ... }:

{
  flake.modules.nixvim.custom =
    { pkgs, ... }:
    {
      extraFiles."after/ftplugin/asciidoc.lua".text = ''
        vim.opt_local.linebreak = true
        vim.opt_local.makeprg = "${lib.getExe pkgs.asciidoctor} %"
        vim.opt_local.spell = true
        vim.opt_local.textwidth = 100

        -- Convert lines into a list.
        vim.keymap.set("n", "<leader>l", "vip:norm I* <CR>")
        vim.keymap.set("v", "<leader>l", ":norm I* <CR>")
      '';
    };
}
