return {
  {
    "mgierada/lazydocker.nvim",
    dependencies = {
      "akinsho/toggleterm.nvim", -- Required dependency for floating terminal
    },
    config = function()
      require("lazydocker").setup({
        border = "curved", -- Optional: use "single", "double", "shadow", or "curved"
        width = 0.9, -- Optional: 90% of editor width
        height = 0.9, -- Optional: 90% of editor height
      })
    end,
    keys = {
      {
        "<leader>dd",
        function()
          require("lazydocker").open()
        end,
        desc = "Lazydocker",
      },
    },
  },
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>dd", group = "Lazydocker", icon = "\u{e7b0}" },
      },
    },
  },
}
