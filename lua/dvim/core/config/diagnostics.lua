local sev = vim.diagnostic.severity

vim.diagnostic.config({
  virtual_lines = false,
  -- virtual_lines = {
  --   current_line = true,
  -- },
  signs = {
    text = {
      [sev.ERROR] = "\u{f057}", --  nf-fa-times_circle
      [sev.WARN] = "\u{f071}", --  nf-fa-warning
      [sev.INFO] = "\u{f05a}", --  nf-fa-info_circle
      [sev.HINT] = "\u{f0335}", -- 󰌵 nf-md-lightbulb
    },
  },
})
