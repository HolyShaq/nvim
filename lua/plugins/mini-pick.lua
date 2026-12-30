return {
  'nvim-mini/mini.pick',
  version = false,
  keys = {
    { '<leader>sf', '<cmd>Pick files<cr>', desc = 'Find files' },
    { '<leader>sg', '<cmd>Pick grep_live<cr>', desc = 'Live grep' },
    { '<leader><leader>', '<cmd>Pick buffers<cr>', desc = 'Find buffers' },
    { '<leader>sh', '<cmd>Pick help<cr>', desc = 'Help tags' },
  },
  opts = {},
}
