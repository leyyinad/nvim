local marks = require("marks")

marks.setup({
  builtin_marks = { ".", "<", ">", "^" },
})

vim.keymap.set("", "mö", "m[", {
  remap = true,
  desc = "Move to previous mark",
})

vim.keymap.set("", "mä", "m]", {
  remap = true,
  desc = "Move to next mark",
})
