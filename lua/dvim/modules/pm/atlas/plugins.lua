return {
  ---@type LazySpec
  {
    "emrearmagan/atlas.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons", -- optional but recommended; or "nvim-mini/mini.icons"
      "esmuellert/codediff.nvim", -- optional (PullRequest diff)
      "sindrets/diffview.nvim", -- optional; or "dlyongemallo/diffview-plus.nvim"
      "folke/snacks.nvim", -- optional (picker, image previews with `image` enabled)
    },
    -- See Configuration below
    ---@type AtlasConfig
    opts = {
      providers = {
        ---@type AtlasForgejoConfig
        forgejo = {
          base_url = "https://code.d7c.de",
          token = vim.env.D7C_FORGEJO_TOKEN,
          cache_ttl = 300,
        },
        ---@type AtlasGitLabConfig
        gitlab = {
          base_url = "https://gitlab.com",
          token = vim.env.GITLAB_TOKEN,
          cache_ttl = 300, -- Set to 0 to disable caching.
        },
      },
    },
  },
}
