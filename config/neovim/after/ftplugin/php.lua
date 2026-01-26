local opt = vim.opt_local

opt.commentstring = "// %s"
opt.makeprg = "php %"

-- Insert a template for new, empty files.
if vim.fn.line("$") == 1 and vim.fn.getline(1) == "" then
  vim.api.nvim_buf_set_lines(0, 0, 0, false, {
    "<?php",
    "",
    "declare(strict_types=1);",
    "",
  })
end

vim.keymap.set("i", ",,", "<Esc>A,<Esc>")
vim.keymap.set("i", ";;", "<Esc>A;<Esc>")
