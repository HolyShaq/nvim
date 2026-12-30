return {
  { -- Silly Automata Plugins
    'eandrju/cellular-automaton.nvim',
    config = function()
      vim.keymap.set('n', '<leader>lolr', '<cmd>CellularAutomaton make_it_rain<CR>')
      vim.keymap.set('n', '<leader>lolg', '<cmd>CellularAutomaton game_of_life<CR>')
    end,
  },

  -- Speed Dating
  { 'tpope/vim-speeddating', event = 'VimEnter' },

  {
    'vyfor/cord.nvim',
    opts = {
      editor = {
        icon = 'https://cdn2.steamgriddb.com/icon_thumb/0e080857e96278e6dba76ac029faf291.png',
        tooltip = 'The universe is, and we are.',
      },
    },
  },
}
