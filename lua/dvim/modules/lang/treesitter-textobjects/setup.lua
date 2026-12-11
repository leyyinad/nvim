local select = require("nvim-treesitter-textobjects.select")
local move = require("nvim-treesitter-textobjects.move")

vim.keymap.set({ "x", "o" }, "as", function()
  select.select_textobject("@local.scope", "locals")
end, { desc = "Select language scope" })

vim.keymap.set({ "n", "x", "o" }, "]s", function()
  move.goto_next_start("@local.scope", "locals")
end, { desc = "Next scope start" })

vim.keymap.set({ "n", "x", "o" }, "[s", function()
  move.goto_previous_start("@local.scope", "locals")
end, { desc = "Previous scope start" })
