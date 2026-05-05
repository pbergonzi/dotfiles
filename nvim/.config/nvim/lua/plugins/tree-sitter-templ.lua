return {
  -- 1. Register the Tree-sitter parser and ensure it is installed
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      -- Add templ to ensure_installed
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "templ" })

      -- SAFELY register the parser
      -- This handles the error: "attempt to call field 'get_parser_configs' (a nil value)"
      local parsers = require("nvim-treesitter.parsers")
      local parser_config = parsers.get_parser_configs and parsers.get_parser_configs() or parsers

      parser_config.templ = {
        install_info = {
          url = "https://github.com/vrischmann/tree-sitter-templ",
          files = { "src/parser.c", "src/scanner.c" },
          branch = "master",
        },
      }

      -- 2. Register filetype and language (outside opts function or inside init)
      -- We do this immediately to ensure detection works
      vim.filetype.add({
        extension = {
          templ = "templ",
        },
      })
      vim.treesitter.language.register("templ", "templ")
    end,
  },

  -- 3. Configure the LSP
  -- Ensure you have the binary: go install github.com/a-h/templ/cmd/templ@latest
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        templ = {},
      },
    },
  },
}
