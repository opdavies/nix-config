{
  flake.modules.nixvim.custom.opts = {
    cmdheight = 0;
    expandtab = true;
    exrc = true;
    foldlevel = 1;
    foldlevelstart = 99;
    foldmethod = "indent";
    inccommand = "split";
    laststatus = 3;
    list = true;
    number = true;
    relativenumber = true;
    scrolloff = 5;
    shiftwidth = 2;
    signcolumn = "yes:1";
    smartindent = true;
    softtabstop = 2;
    splitbelow = true;
    splitright = true;
    swapfile = false;
    syntax = "on";
    tabstop = 2;
    termguicolors = true;
    updatetime = 1000;
    wrap = false;
  };
}
