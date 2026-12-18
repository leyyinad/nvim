require("snacks").setup(
  ---@type snacks.Config
  {
    animate = { enabled = true },
    bigfile = { enabled = true },
    bufdelete = { enabled = true },
    dim = { enabled = true },
    indent = { enabled = true },
    input = { enabled = true },
    notifier = { enabled = true },
    picker = {
      enabled = true,
      layout = {
        cycle = true,
        preset = "dropdown",
        layout = {
          width = 0.9,
        },
      },
      matcher = {
        frecency = true,
      },
    },
    quickfile = { enabled = true },
    statuscolumn = {
      enabled = true,
      left = { "mark", "sign" },
      right = { "fold", "git" },
      folds = {
        open = false,
        git_hl = false,
      },
      got = {
        patterns = { "GitSign", "MiniDiffSign" },
      },
      refresh = 50,
    },
    words = { enabled = true },
    image = { enabled = true },
    dashboard = require("dvim.modules.bundles.snacks.dashboard"),
    toggle = { enabled = true },
  }
)
