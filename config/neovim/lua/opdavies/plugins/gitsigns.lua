local set = vim.keymap.set

set("n", "[h", "<cmd>Gitsigns prev_hunk<CR>")
set("n", "]h", "<cmd>Gitsigns next_hunk<CR>")

set("n", "<leader>hR", "<cmd>Gitsigns reset_buffer<CR>")
set("n", "<leader>hS", "<cmd>Gitsigns stage_buffer<CR>")
set("n", "<leader>hr", "<cmd>Gitsigns reset_hunk<CR>")
set({ "n", "v" }, "<leader>hs", "<cmd>Gitsigns stage_hunk<CR>")

set("x", "<leader>hu", "<cmd>Gitsigns undo_stage_hunk<CR>")
