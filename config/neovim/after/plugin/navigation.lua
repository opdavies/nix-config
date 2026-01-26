local set = vim.keymap.set

set('n', '<leader>a', function()
  vim.cmd('$argadd %')
  vim.cmd('argdedup')
end)

set('n', '<leader>e', function()
  vim.cmd.args()
end)

for i = 1, 5 do
  set('n', '<leader>' .. i, function()
    vim.cmd('silent! ' .. i .. 'argument')
  end)
end
