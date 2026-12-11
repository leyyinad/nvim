local hop = require("hop")
local directions = require("hop.hint").HintDirection

hop.setup({})

vim.api.nvim_create_autocmd("BufWinEnter", {
  group = vim.api.nvim_create_augroup("CustomBufferKeymaps", { clear = true }),
  callback = function(args)
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(args.buf) then
        return
      end

      local buftype = vim.bo[args.buf].buftype
      local ft = vim.bo[args.buf].ft
      local cmdwintype = vim.fn.getcmdwintype()

      if buftype ~= "" or cmdwintype ~= "" or ft == "git" then
        return
      end

      vim.keymap.set({ "n", "x", "o" }, "<CR>", function()
        hop.hint_words({
          direction = directions.AFTER_CURSOR | directions.BEFORE_CURSOR,
        })
      end, {
        buffer = args.buf,
        desc = "Hop to word",
        silent = true,
      })
    end)
  end,
})
