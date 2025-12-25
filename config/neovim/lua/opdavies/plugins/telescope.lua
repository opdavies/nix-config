require("telescope").setup {
  defaults = {
    layout_config = {
      prompt_position = "top",
    },

    sorting_strategy = "ascending",
  },
}

pcall(require("telescope").load_extension, "fzf")

local builtin = require "telescope.builtin"

vim.keymap.set("n", "<leader>/", builtin.current_buffer_fuzzy_find)
vim.keymap.set("n", "<leader>fb", builtin.buffers)
vim.keymap.set("n", "<leader>fd", builtin.find_files)
vim.keymap.set("n", "<leader>fg", builtin.live_grep)
vim.keymap.set("n", "<leader>fh", builtin.help_tags)

vim.keymap.set({ "n", "v" }, "<leader>gw", builtin.grep_string)
