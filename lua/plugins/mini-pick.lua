return {
  'nvim-mini/mini.pick',
  version = false,
  keys = {
    { '<leader>sf', '<cmd>Pick files<cr>', desc = 'Find files' },
    { '<leader>sg', '<cmd>Pick grep_live<cr>', desc = 'Live grep' },
    { '<leader><leader>', '<cmd>Pick buffers<cr>', desc = 'Find buffers' },
    { '<leader>sh', '<cmd>Pick help<cr>', desc = 'Help tags' },
  },
  opts = {
    mappings = {
      choose_in_vsplit = '<S-CR>',
      choose_in_split = '<C-S-CR>',

      -- Open selected file's directory in Oil
      open_in_oil = {
        char = '<M-CR>', -- in Vim/Neovim notation, <C--> is often sent/parsed as <C-_>
        func = function()
          local entry = MiniPick.get_picker_matches().current
          if not entry then
            return true
          end
          local path = type(entry) == 'table' and (entry.path or entry.text) or entry
          local dir = vim.fn.fnamemodify(path, ':h')
          -- Close the picker cleanly before opening Oil
          vim.schedule(function()
            require('oil').open_float(dir)
          end)
          return true -- stops/closes the picker
        end,
      },
    },

    -- Center window
    window = {
      config = function()
        local width = math.floor(vim.o.columns * 0.8)
        local height = math.floor(vim.o.lines * 0.7)
        return {
          relative = 'editor',
          anchor = 'NW',
          width = width,
          height = height,
          row = math.floor((vim.o.lines - height) * 0.5),
          col = math.floor((vim.o.columns - width) * 0.5),
        }
      end,
    },
  },
}
