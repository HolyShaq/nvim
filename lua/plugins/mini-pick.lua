return {
  "nvim-mini/mini.pick",
  version = false,
  lazy = false, -- or use `cmd = "Pick"` / `keys` below to lazy-load
  keys = {
    { "<leader>sf", "<cmd>Pick files<cr>", desc = "Find files" },
    { "<leader>sg", "<cmd>Pick grep_live<cr>", desc = "Live grep" },
    { "<leader><leader>", "<cmd>Pick buffers<cr>", desc = "Find buffers" },
    { "<leader>sh", "<cmd>Pick help<cr>", desc = "Help tags" },
  },
  config = function()
    require("mini.pick").setup()
  end,
}
