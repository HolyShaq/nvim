require 'config.options'
require 'config.keybinds'
require 'config.autocmd'
require 'config.lazy'

-- Treesitter Highlighting, Folding, Incremental Selection
vim.api.nvim_create_autocmd('FileType', {
  pattern = { '<filetype>' },
  callback = function()
    vim.treesitter.start()
    vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.wo[0][0].foldmethod = 'expr'
  end,
})
