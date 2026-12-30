return {
  'nvim-mini/mini.pick',
  version = false,
  dependencies = {
    { 'nvim-mini/mini.extra', version = false, opts = {} },
  },
  keys = {
    { '<leader>sf', '<cmd>Pick files<cr>', desc = 'Find files' },
    { '<leader>sg', '<cmd>Pick grep_live<cr>', desc = 'Live grep' },
    { '<leader><leader>', '<cmd>Pick buffers<cr>', desc = 'Find buffers' },
    { '<leader>sh', '<cmd>Pick help<cr>', desc = 'Help tags' },

    -- Extras
    {
      '<leader>sw',
      function()
        require('mini.pick').builtin.grep { pattern = vim.fn.expand '<cword>' }
      end,
      desc = 'Grep current word',
    },
    { '<leader>sk', '<cmd>Pick keymaps<cr>', desc = 'Keymaps' },
    { '<leader>sc', '<cmd>Pick commands<cr>', desc = 'Commands' },
    { '<leader>sd', '<cmd>Pick diagnostic<cr>', desc = 'Diagnostics' },
    { '<leader>sr', '<cmd>Pick explorer<cr>', desc = 'File explorer' },
  },
  opts = {
    options = {
      content_from_bottom = true,
    },
    mappings = {
      choose_in_vsplit = '<S-CR>',
      choose_in_split = '<C-S-CR>',

      -- Open selected file's directory in Oil
      open_in_oil = {
        char = '<C-o>', -- in Vim/Neovim notation, <C--> is often sent/parsed as <C-_>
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
        local width = math.floor(vim.o.columns * 0.7)
        local height = math.floor(vim.o.lines * 0.6)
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

  -- Transparent window
  config = function(_, opts)
    require('mini.pick').setup(opts)

    vim.api.nvim_create_autocmd('User', {
      pattern = 'MiniPickStart',
      callback = function()
        local win = MiniPick.get_picker_state().windows.main
        vim.wo[win].winblend = 5 -- 0 is opaque, 100 is fully blended
      end,
    })
  end,
}
