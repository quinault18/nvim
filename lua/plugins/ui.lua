-- Visual polish. None of these add or change keybindings.
return {
  -- Colorscheme: tokyonight "night" with cleaner floats/sidebars.
  {
    "folke/tokyonight.nvim",
    opts = {
      style = "night",
      styles = { sidebars = "dark", floats = "dark" },
      lualine_bold = true,
    },
  },

  -- Inline diagnostics rendered as tidy virtual lines instead of raw virtual text.
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "VeryLazy",
    priority = 1000,
    opts = {
      preset = "modern",
      options = { show_source = true, multilines = { enabled = true } },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = { diagnostics = { virtual_text = false } }, -- handled by tiny-inline-diagnostic
  },

  -- Sticky function/class header at the top of the window.
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = "LazyFile",
    opts = { max_lines = 3, multiline_threshold = 1, separator = nil },
  },

  -- Smooth cursor trail.
  {
    "sphamba/smear-cursor.nvim",
    event = "VeryLazy",
    opts = { stiffness = 0.8, trailing_stiffness = 0.5, distance_stop_animating = 0.5 },
  },

  -- Rounded borders on completion + docs, and a nicer LSP hover border.
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        menu = { border = "rounded" },
        documentation = { window = { border = "rounded" } },
      },
      signature = { window = { border = "rounded" } },
    },
  },
  {
    "folke/noice.nvim",
    opts = { presets = { lsp_doc_border = true, long_message_to_split = true } },
  },

  -- Bufferline: slimmer separators.
  {
    "akinsho/bufferline.nvim",
    opts = { options = { separator_style = "thin", always_show_bufferline = false } },
  },
}
