local lga_actions = require "telescope-live-grep-args.actions"
local telescope = require "telescope"

telescope.setup {
  defaults = {
    layout_config = {
      prompt_position = "top",
    },

    sorting_strategy = "ascending",
  },

  extensions = {
    live_grep_args = {
      auto_quoting = true,

      mappings = {
        i = {
          ["<C-i>"] = lga_actions.quote_prompt { postfix = " --iglob " },
          ["<C-k>"] = lga_actions.quote_prompt(),
        },
      },
    },
  },
}

pcall(telescope.load_extension, "fzf")
pcall(telescope.load_extension, "live_grep_args")

local builtin = require "telescope.builtin"

vim.keymap.set("n", "<leader>/", builtin.current_buffer_fuzzy_find)
vim.keymap.set("n", "<leader>fb", builtin.buffers)
vim.keymap.set("n", "<leader>fd", builtin.find_files)
vim.keymap.set("n", "<leader>fg", telescope.extensions.live_grep_args.live_grep_args)
vim.keymap.set("n", "<leader>fh", builtin.help_tags)

vim.keymap.set({ "n", "v" }, "<leader>gw", builtin.grep_string)
