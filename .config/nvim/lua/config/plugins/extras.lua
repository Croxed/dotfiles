-- These features do not affect the first frame, so initialize them afterwards.
vim.api.nvim_create_autocmd('VimEnter', {
  once = true,
  callback = function()
    vim.schedule(function()
      require 'kickstart.plugins.indent_line'
      require 'kickstart.plugins.lint'
    end)
  end,
})

vim.api.nvim_create_autocmd('InsertEnter', {
  once = true,
  callback = function()
    require 'kickstart.plugins.autopairs'
  end,
})

-- Load the explorer only when it is requested.
vim.keymap.set('n', '<leader>d', function()
  require 'kickstart.plugins.neo-tree'
  vim.cmd 'Neotree toggle'
end, { desc = 'Toggle file explorer', silent = true })

