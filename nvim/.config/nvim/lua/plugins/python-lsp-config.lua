-- ~/.config/nvim/lua/plugins/python.lua (or similar)
return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      pyright = {
        settings = {
          pyright = {
            disableOrganizeImports = true, -- Let Ruff organize imports
          },
          python = {
            analysis = {
              -- ignore = { '*' }, -- Uncomment if using Ruff *only* for linting
              typeCheckingMode = "basic", -- Or "strict", "off"
            },
          },
        },
      },
      ruff_lsp = {
        -- Disable hover for ruff_lsp if Pyright handles it
        -- Need to use on_attach for this
        init_options = {
          settings = {
            lint = {
              enable = true, -- Keep linting on Ruff
            },
            format = {
              enable = true, -- Keep formatting on Ruff
            },
          },
        },
      },
    },
  },
}
