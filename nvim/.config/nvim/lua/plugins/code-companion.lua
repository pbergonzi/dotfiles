return {
  {
    "olimorris/codecompanion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    opts = {
      -- Set the adapter to gemini_cli for all interactions
      interactions = {
        chat = {
          adapter = "gemini_cli",
        },
        inline = {
          adapter = "gemini_cli",
        },
      },
      adapters = {
        acp = {
          gemini_cli = function()
            return require("codecompanion.adapters").extend("gemini_cli", {
              defaults = {
                -- Options: "oauth-personal", "gemini-api-key", "vertex-ai"
                auth_method = "oauth-personal",
              },
            })
          end,
        },
      },
    },
    -- Keymaps starting with <Leader>C
    keys = {
      { "<leader>Ca", "<cmd>CodeCompanionActions<cr>", desc = "CodeCompanion Actions" },
      { "<leader>Cc", "<cmd>CodeCompanionChat Toggle<cr>", desc = "CodeCompanion Chat" },
      { "<leader>Ci", "<cmd>CodeCompanion<cr>", desc = "CodeCompanion Inline" },
    },
  },
  -- Optional: Configure Which-Key to group the <Leader>C commands
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>C", group = "CodeCompanion", icon = " " },
      },
    },
  },
}
