return {
  ---@type LazySpec
  {
    "sudoscrawl/midnight.nvim",
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("midnight-night")
    end,
  },
}
