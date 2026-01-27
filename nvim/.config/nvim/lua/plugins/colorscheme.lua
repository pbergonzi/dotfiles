return {
  {
    "folke/tokyonight.nvim",
    lazy = true,
    priority = 1000,
    opts = {
      style = "night", -- or 'storm', 'day', etc.
      on_highlights = function(hl, colors)
        hl.CursorLineNr = { fg = "orange", bold = true }
        hl.LineNr = { fg = "grey" } -- Example: yellow line numbers
        hl.LineNrAbove = { fg = "grey" }
        hl.LineNrBelow = { fg = "grey" }
      end,
    },
  },
}
