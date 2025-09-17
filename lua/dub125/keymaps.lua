vim.g.mapleader = ' '

vim.keymap.set('n', '<leader>w', '<cmd>write<cr>')

-- Copy Paste from clipboard

vim.keymap.set({'n', 'x'}, 'gy', '"+y')
vim.keymap.set({'n', 'x'}, 'gp', '"+p')

-- select all text in current buffer
vim.keymap.set('n', '<leader>a', ':keepjumps normal! ggVG<cr>')

vim.keymap.set('n', '<leader>pv', vim.cmd.Ex)


vim.keymap.set("n", "<leader>dv", function()
  -- Get the current virtual_text setting
  local current_virtual_text = vim.diagnostic.config().virtual_text

  -- Toggle the virtual_text setting
  vim.diagnostic.config({ virtual_text = not current_virtual_text })
end, { desc = "Toggle diagnostics virtual text" })
