return {
  -- Smart Cargo.toml dependency helper
  {
    "saecki/crates.nvim",
    tag = "stable",
    event = { "BufRead Cargo.toml" },
    config = function()
      require("crates").setup()
    end,
  },

  -- Supercharged Rust tooling (handles Cargo integration)
  {
    "mrcjkb/rustaceanvim",
    version = "^5", -- Recommended version
    lazy = false, -- This plugin is already lazy-loaded
  },
}
