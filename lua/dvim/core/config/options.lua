vim.opt.autoindent = true
vim.opt.clipboard = { "unnamed", "unnamedplus" }
vim.opt.completeopt = "menu,fuzzy,nearest,noinsert,menuone,noselect,popup,preview"
vim.opt.cursorline = true
vim.opt.diffopt = {
  "internal",
  "filler",
  "closeoff",
  "context:12",
  "algorithm:histogram",
  "linematch:200",
  "indent-heuristic",
  "vertical",
}
vim.opt.expandtab = true
vim.opt.fillchars = { diff = "" }
vim.opt.foldclose = "all"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldmethod = "indent"
vim.opt.formatexpr = "v:lua.require'conform'.formatexpr()"
vim.opt.mousescroll = "ver:1,hor:6"
vim.opt.number = false
vim.opt.relativenumber = false
vim.opt.scrolloff = 8
vim.opt.sessionoptions = "blank,buffers,curdir,folds,globals,help,tabpages,winsize,winpos,terminal,localoptions"
vim.opt.shiftwidth = 2
vim.opt.showtabline = 2
vim.opt.softtabstop = 2
vim.opt.splitright = true
vim.opt.tabstop = 2
vim.opt.termguicolors = true
vim.opt.timeoutlen = 200
-- vim.cmd([[ set wildcharm=<C-z>]])
vim.opt.wildmode = "noselect:lastused,full"
vim.opt.wildoptions = "pum"
vim.opt.winborder = "rounded"
vim.opt.winminwidth = 5
vim.opt.wrap = false
