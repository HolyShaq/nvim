local js_ts_formatters = { 'prettierd', 'prettier', stop_after_first = true }

return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  keys = {
    {
      '<leader>f',
      function()
        require('conform').format { async = true }
      end,
      mode = '',
      desc = 'Format buffer',
    },
  },

  ---@module "conform"
  ---@type conform.setupOpts
  opts = {
    formatters_by_ft = {
      -- JS shit
      javascript = js_ts_formatters,
      javascriptreact = js_ts_formatters,
      typescript = js_ts_formatters,
      typescriptreact = js_ts_formatters,
      svelte = js_ts_formatters,

      -- The Better Ones
      python = { 'isort', 'black' },
      lua = { 'stylua' },
      -- java = { 'google-java-format' },
      -- dart = { 'dart_format' },
      -- rust = { 'rustfmt' },
      -- typst = { 'typstyle', 'prettypst', stop_after_first = true },
      -- gdscript = { 'gdformat' },
    },
    default_format_opts = {
      lsp_format = 'fallback',
    },
    format_on_save = { timeout_ms = 500 },
  },
  init = function()
    vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
  end,
}
