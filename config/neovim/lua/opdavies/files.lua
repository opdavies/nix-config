vim.api.nvim_create_user_command("Files", function()
  vim.schedule(function()
    local builtin = require("telescope.builtin")

    local ok = pcall(builtin.git_files, {
      -- Filter results to only include files under cwd -- This uses a custom
      -- "path_display" to hide parent dirs -- and a custom "find_command" to
      -- restrict output.
      git_command = {
        "git",
        "-C",
        vim.fn.getcwd(),
        "ls-files",
        "--cached",
        "--exclude-standard",
        "--others",
      },

      show_untracked = true,
    })

    if not ok then
      builtin.find_files()
    end
  end)
end, {})
