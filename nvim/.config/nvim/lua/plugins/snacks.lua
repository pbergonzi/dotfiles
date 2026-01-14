return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          hidden = true, -- dotfiles like .env
          ignored = true, -- gitignored like node_modules
        },
      },
    },
  },
}
