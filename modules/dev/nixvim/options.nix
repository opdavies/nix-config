{
  flake.modules.nixvim.custom.opts = {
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
    spellfile = toString ./spell/en.utf-8.add;
    spelllang = "en_gb";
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
