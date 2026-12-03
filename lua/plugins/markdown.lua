-- Markdown, two ways:
--   1. In-buffer rendering (render-markdown.nvim, from the lang.markdown extra):
--      pretty headings, aligned tables, code blocks, callouts, checkboxes, links.
--      Toggle with <leader>um.
--   2. Browser preview (markdown-preview.nvim, <leader>cp): full GitHub-style
--      rendering with tables, Mermaid diagrams, KaTeX math and synced scrolling.
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      -- Re-render while typing in insert mode too, so tables stay aligned.
      render_modes = { "n", "c", "t", "i" },
      anti_conceal = { enabled = true },
      heading = {
        sign = false,
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
        width = "block",
        left_pad = 1,
        right_pad = 1,
      },
      code = {
        sign = false,
        style = "full",
        width = "block",
        left_pad = 1,
        right_pad = 1,
        border = "thin",
      },
      -- Tables are drawn with box characters and padded to align cell widths.
      pipe_table = {
        enabled = true,
        preset = "round",
        style = "full",
        cell = "padded",
        alignment_indicator = "─",
      },
      checkbox = {
        enabled = true,
        unchecked = { icon = "󰄱 " },
        checked = { icon = "󰱒 " },
      },
      bullet = { icons = { "●", "○", "◆", "◇" } },
      link = { enabled = true },
      latex = { enabled = false }, -- needs extra tooling; KaTeX works in the browser preview
    },
  },

  {
    "iamcco/markdown-preview.nvim",
    init = function()
      vim.g.mkdp_filetypes = { "markdown" }
      vim.g.mkdp_auto_close = 0 -- keep the tab open when switching buffers
      vim.g.mkdp_theme = "dark"
      vim.g.mkdp_page_title = "${name}"
      vim.g.mkdp_preview_options = {
        mkit = {},
        katex = {},
        uml = {},
        maid = {}, -- Mermaid diagram options
        disable_sync_scroll = 0,
        sync_scroll_type = "middle",
        hide_yaml_meta = 1,
        sequence_diagrams = {},
        flowchart_diagrams = {},
        content_editable = false,
        disable_filename = 0,
        toc = {},
      }
    end,
  },

  -- Turn off markdownlint diagnostics (the lang.markdown extra enables them).
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.markdown = nil
    end,
  },

  -- Parsers for highlighting markdown, its inline syntax and Mermaid blocks.
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "markdown", "markdown_inline", "mermaid" })
    end,
  },
}
