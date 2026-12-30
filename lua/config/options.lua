-- General
vim.opt.number = true -- Show line number
vim.opt.relativenumber = true -- Show relative line number
vim.opt.tabstop = 4 -- Tab size
vim.opt.shiftwidth = 4 -- Shift size
vim.opt.breakindent = true -- Indent broken lines
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep 10 lines above and below the cursor
vim.opt.scrolloff = 10

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sync clipboard between OS and Neovim.
vim.schedule(function()
  vim.opt.clipboard = 'unnamedplus'
end)

-- Misc
vim.opt.timeoutlen = 300
vim.opt.mouse = 'a' -- Enable mouse for all modes
vim.opt.undofile = true -- Save undo history
vim.opt.signcolumn = 'yes' -- Sign column
vim.opt.cursorline = true -- Highlight current line
vim.opt.showmode = false -- Hide mode
vim.opt.updatetime = 250 -- Decrease update time
vim.opt.inccommand = 'split' -- Live preview of substitutions
vim.opt.wildmenu = true -- Enable wildmenu
vim.opt.wildmode = 'longest:full,full' -- Wildmenu options
vim.opt.fillchars:append { eob = ' ' } -- Remove ugly icky ~ on end of buffer
vim.g.have_nerd_font = true -- Nerd Font
vim.o.cmdheight = 0

-- Disable comment extending after newline input
vim.cmd 'autocmd BufEnter * set formatoptions-=cro'
vim.cmd 'autocmd BufEnter * setlocal formatoptions-=cro'

-- Neovide
vim.g.neovide_fullscreen = true
vim.o.guifont = 'MesloLGM Nerd Font:h13'
-- vim.g.neovide_cursor_vfx_mode = 'sonicboom'
