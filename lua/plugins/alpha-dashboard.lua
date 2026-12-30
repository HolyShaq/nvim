local quotes = {
  -- Outer Wilds
  {
    'The universe is, and we are.',
    "I'm ready.",
  },
  {
    'Science compels us to',
    'explode the sun!',
  },
  {
    'This song is new to me,',
    'but I am honored to be a part of it.',
  },
  {
    'Mallow, my better 50 percent!',
  },
  {
    'Yarrow, stop using this board',
    'to flirt with my sister.',
  },
  {
    'Ship log updated.',
  },
  {
    'Fear of failure is',
    'a poor reason not to try.',
  },
  {
    'Our curiosity goes with you on your journey.',
    'You walk in the footsteps of those who came before you,',
    'and your path guides those who will follow later.',
  },
  {
    'Foli, are you still here?',
    'I am unsure how to survive in this place without you.',
    '(I am unsure of how to be me without you.)',
  },
  {
    'The future is always built on the past,',
    "even if we won't get to see it.",
  },
  {
    'Is the hardest part of this tragedy not knowing who we may have lost?',
    'Or will the hardest part come later, when we learn?',
    '(Be well, Aunt Melorae...)',
  },
  {
    '- Imagine if there were two volcanic moons.',
    '- Hypothesis: There can exist too much lava.',
    '- I’d strongly prefer we test the null hypothesis.',
  },
  {
    'When you reach the Quantum Moon,',
    'recall these Nomai,',
    'and carry their curiosity onward with you.',
  },
  {
    'As a child, I considered such unknowns sinister.',
    'Now, though, I understand they bear no ill will.',
    'The universe is, and we are.',
    "I'm ready.",
  },
  {
    'The stars were beautiful, weren’t they?',
    'Even if our star is what ultimately killed us.',
    'I’ll wait here and remember them while you gather everybody.',
  },
  {
    'It’s tempting to linger in this moment,',
    'while every possibility still exists.',
    'But unless they are collapsed by an observer,',
    'they will never be more than possibilities.',
  },
  {
    'Are you certain you want to remember me?',
  },
  {
    'Every decision is made in darkness.',
    'Only by making a choice can we learn whether it was right or not.',
  },
  {
    'It’s the kind of thing that makes you glad you stopped',
    'and smelled the pine trees along the way, you know?',
  },
  {
    'Then it’s time!',
    'Time to send our spark out into the darkness.',
  },
  {
    'Come, sit with me, my fellow traveler.',
    'Let’s sit together and watch the stars die.',
  },
  {
    'Is sending a being’s memories back in time',
    'the same as sending the being itself back in time?',
  },
}

return {
  {
    'goolord/alpha-nvim',
    dependencies = { 'nvim-mini/mini.pick' },
    config = function()
      math.randomseed(os.time())

      local alpha = require 'alpha'
      local dashboard = require 'alpha.themes.dashboard'

      -- Center each line of a quote relative to its longest line
      local function center_quote(quote)
        local width = vim.fn.strdisplaywidth

        local max_width = 0
        for _, str in ipairs(quote) do
          max_width = math.max(max_width, width(str))
        end

        -- Two blank lines to separate the quote from the menu
        local centered = { '', '' }
        for _, str in ipairs(quote) do
          local padding = max_width - width(str)
          local left = math.floor(padding / 2)
          table.insert(centered, string.rep(' ', left) .. str .. string.rep(' ', padding - left))
        end

        return centered
      end

      -- Set header
      dashboard.section.header.val = {
        '⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀',
        '⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀',
        '⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣴⣾⣿⣄⠀⠀⠀⠀⠀⠈⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣿⣿⣄⠀⠀⠀⠀⠀⠀⢴⣾⣿⣄⠀⠀⠀⠀⠀⠀⠀⠀',
        '⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⣶⣿⣿⣿⡿⠛⠉⠀⠀⠀⠀⠀⠀⠈⢿⣿⣿⣟⠛⠛⠛⠛⣻⣿⣿⡿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣆⠀⠀⠀⠀⠀⠈⢿⣿⣿⣆⠀⠀⠀⠀⠀⠀⠀',
        '⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣴⣾⣿⣿⣿⠟⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢻⣿⣿⣦⠀⠀⣼⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⡟⢻⣿⣿⣆⠀⠀⠀⠀⠀⠀⢻⣿⣿⣧⠀⠀⠀⠀⠀⠀',
        '⠀⠀⠀⠀⠀⠀⢀⣤⣶⣿⣿⣿⡿⠛⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠹⣿⣿⣷⣼⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⡟⠀⠀⠻⣿⣿⣧⡀⠀⠀⠀⠀⠀⢻⣿⣿⣧⠀⠀⠀⠀⠀',
        '⠀⠀⠀⣀⣤⣾⣿⣿⣿⠟⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠹⣿⣿⣿⣿⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⠏⠀⠀⠀⠀⠙⣿⣿⣷⡀⠀⠀⠀⠀⠀⠹⣿⣿⣷⡀⠀⠀⠀',
        '⠀⠀⠀⠙⣿⣿⣿⡍⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⣿⣷⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⣷⡄⠀⠀⠀⠀⠀⠙⣿⣿⣷⡀⠀⠀⠀⠀⢠⣾⣿⣿⠃⠀⠀⠀',
        '⠀⠀⠀⠀⠈⢿⣿⣿⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⣿⢿⣿⣿⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⣿⣿⣄⠀⠀⠀⠀⠀⠘⢿⣿⣿⣄⠀⠀⣠⣿⣿⡿⠁⠀⠀⠀⠀',
        '⠀⠀⠀⠀⠀⠈⢿⣿⣿⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⡿⠁⠈⢿⣿⣿⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⣿⣿⣆⠀⠀⠀⠀⠀⠈⢿⣿⣿⣆⣰⣿⣿⡿⠁⠀⠀⠀⠀⠀',
        '⠀⠀⠀⠀⠀⠀⠈⢻⣿⣿⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⣿⣿⡟⠁⠀⠀⠈⢻⣿⣿⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢻⣿⣿⣦⠀⠀⠀⠀⠀⠀⢿⣿⣿⣿⣿⡟⠁⠀⠀⠀⠀⠀⠀',
        '⠀⠀⠀⠀⠀⠀⠀⠀⢻⣿⣿⡧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢼⣿⣿⡟⠀⠀⠀⠀⠀⠀⢻⣿⣿⡧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⣿⣿⡧⠀⠀⠀⠀⠀⠀⢻⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀',
        '⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠋⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠀⠀⠀⠀⠀⠀⠀⠀⠹⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀',
        '',
        '',
      }

      -- Set random quote
      dashboard.section.footer.val = center_quote(quotes[math.random(#quotes)])

      -- Set menu
      dashboard.section.buttons.val = {
        dashboard.button('f', ' > Find file', '<cmd>Pick files<CR>'),
        dashboard.button('s', ' > Settings', '<cmd>Oil --float ' .. vim.fn.fnameescape(vim.fn.stdpath 'config') .. '<CR>'),
        dashboard.button('q', ' > Quit NVIM', '<cmd>qa<CR>'),
      }

      -- Subtle load time, filled in once startup finishes
      local load_time = {
        type = 'text',
        val = ' ', -- reserves the line
        opts = { position = 'center', hl = 'Comment' },
      }

      -- Blank lines needed above the content to center it
      local function top_padding()
        local height = #dashboard.section.header.val
          + 2 -- gap below header
          + (#dashboard.section.buttons.val * 2 - 1) -- buttons are spaced by 1
          + #dashboard.section.footer.val
          + 2 -- gap and load time
        return math.max(0, math.floor((vim.o.lines - vim.o.cmdheight - height) / 2))
      end

      dashboard.config.layout = {
        { type = 'padding', val = top_padding },
        dashboard.section.header,
        { type = 'padding', val = 2 },
        dashboard.section.buttons,
        dashboard.section.footer,
        { type = 'padding', val = 1 },
        load_time,
      }

      vim.api.nvim_create_autocmd('User', {
        pattern = 'LazyVimStarted',
        once = true,
        callback = function()
          local stats = require('lazy').stats()
          -- load_time.val = string.format('Loaded %d plugins in %.0f ms', stats.loaded, stats.startuptime)
          load_time.val = string.format('Loaded in %.0f ms', stats.loaded, stats.startuptime)
          pcall(vim.cmd.AlphaRedraw)
        end,
      })

      -- Send config to alpha
      alpha.setup(dashboard.opts)

      -- Disable folding on alpha buffer
      vim.cmd [[
          autocmd FileType alpha setlocal nofoldenable
      ]]
    end,
  },
}
