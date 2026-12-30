local function chainsaw(method)
  return function()
    require('chainsaw')[method]()
  end
end

return {
  'chrisgrieser/nvim-chainsaw',
  event = 'VeryLazy', -- so existing log lines get their signs
  opts = {}, -- required, even if empty (calls setup)
  keys = {
    -- variable under cursor, or visual selection
    { '<leader>cl', chainsaw 'variableLog', mode = { 'n', 'x' }, desc = 'Log: print variable' },
    { '<leader>ct', chainsaw 'typeLog', mode = { 'n', 'x' }, desc = 'Log: type' },

    -- no variable needed
    { '<leader>cm', chainsaw 'messageLog', desc = 'Log: message' },
    { '<leader>ce', chainsaw 'emojiLog', desc = 'Log: emoji (control flow)' },
    { '<leader>cs', chainsaw 'stacktraceLog', desc = 'Log: stacktrace' },
    { '<leader>cp', chainsaw 'timeLog', desc = 'Log: timer start/stop' },

    -- cleanup: whole buffer, or only the selected lines
    { '<leader>cr', chainsaw 'removeLogs', mode = { 'n', 'x' }, desc = 'Log: remove all' },
  },
}
