local k = vim.keycode

local map = function(mode, lhs, rhs, opts)
  vim.keymap.set(mode, lhs, rhs, opts)
end

local nmap = function(lhs, rhs, opts)
  map("n", lhs, rhs, opts)
end

nmap("-", vim.cmd.Ex)
nmap("<C-f>", "<cmd>silent !tmux new-window start-tmux<CR>")
nmap("<leader><leader>x", "<cmd>source %<CR>", { desc = "Execute the current file" })
nmap("<leader>ci", "<cmd>!composer install<CR>")
nmap("<leader>dc", "<cmd>!drush cache-rebuild<CR>")
nmap("<leader>du", "<cmd>!drush updatedb<CR>")
nmap("<leader>ec", "<cmd>edit composer.json<CR>")
nmap("<leader>ef", "<cmd>edit flake.nix<CR>")
nmap("<leader>f", function()
  vim.lsp.buf.format()
end)
nmap("<leader>t", vim.cmd.tabnew)
nmap("<leader>x", "<cmd>.lua<CR>", { desc = "Execute the current line" })

-- Toggle hlsearch if it's on, otherwise just do "enter".
nmap("<CR>", function()
  ---@diagnostic disable-next-line: undefined-field
  if vim.v.hlsearch == 1 then
    vim.cmd.nohl()
    return ""
  else
    return k "<CR>"
  end
end, { expr = true })

map({ "i", "n" }, "<C-s>", "<Esc>w<CR>")

-- Copy to the system clipboard.
map({ "n", "x" }, "<leader>y", '"+y')
