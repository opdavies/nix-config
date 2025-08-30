{ lib, ... }:

{
  flake.modules.nixvim.custom =
    { pkgs, ... }:
    {
      extraFiles."after/ftplugin/asciidoc.lua".text = ''
        vim.opt_local.makeprg = "${lib.getExe pkgs.asciidoctor} %";
      '';
    };
}
