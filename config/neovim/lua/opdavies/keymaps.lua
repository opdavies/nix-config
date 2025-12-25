local k = vim.keycode
local set = vim.keymap.set

-- Toggle hlsearch if it's on, otherwise just do "enter".
set("n", "<CR>", function()
  ---@diagnostic disable-next-line: undefined-field
  if vim.v.hlsearch == 1 then
    vim.cmd.nohl()
    return ""
  else
    return k "<CR>"
  end
end, { expr = true })

set("n", "<leader>pv", vim.cmd.Ex)
