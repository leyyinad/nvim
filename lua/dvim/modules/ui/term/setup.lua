vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("custom-term-open", {}),
  callback = function(args)
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(args.buf) then
        return
      end

      local win = vim.fn.bufwinid(args.buf)
      if win == -1 then
        return
      end

      if vim.api.nvim_win_get_config(win).relative ~= "" then
        return
      end

      local ignore = { snacks_dashboard = true, snacks_terminal = true }
      if ignore[vim.bo[args.buf].filetype] then
        return
      end

      for opt, val in pairs({
        number = false,
        relativenumber = false,
        ruler = false,
        statusline = "",
        tabline = "",
        title = false,
        winbar = "",
      }) do
        vim.api.nvim_set_option_value(opt, val, { scope = "local", win = win })
      end
    end)
  end,
})
