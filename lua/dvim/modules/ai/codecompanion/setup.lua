local codecompanion = require("codecompanion")

codecompanion.setup({
  -- Use the built-in opencode ACP adapter, which spawns `opencode acp`
  -- and inherits the existing opencode configuration (omlx provider,
  -- coder-qwen4 model, agents, MCP servers, etc.)
  interactions = {
    chat = {
      adapter = "opencode",
    },
    inline = {
      adapter = "opencode",
    },
  },

  -- display = {
  --   chat = {
  --     show_settings = true, -- Show the adapter/model at the top of the chat buffer
  --   },
  -- },

  -- Prompt library for custom prompts
  prompt_library = {
    markdown = {
      dirs = {
        vim.fn.stdpath("config") .. "/prompts",
      },
    },
  },
})
