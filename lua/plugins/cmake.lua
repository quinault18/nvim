-- neocmakelsp: CMake language server (completion, diagnostics, formatting).
-- Mason installs the `neocmakelsp` package for the `neocmake` lspconfig server.
--
-- Formatting: conform.nvim has no formatter registered for cmake, so LazyVim's
-- format-on-save falls through to LSP formatting, which neocmakelsp provides.
-- See lua/config/autocmds.lua for the cmake format-on-save pin.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        neocmake = {},
      },
    },
  },
}
