return {
  "linux-cultist/venv-selector.nvim",
  dependencies = {
    { "nvim-telescope/telescope.nvim", version = "*", dependencies = { "nvim-lua/plenary.nvim" } }, -- optional: you can also use fzf-lua, snacks, mini-pick instead.
  },
  ft = "python", -- Load when opening Python files
  cmd = { "VenvSelect", "VenvSelectLog", "VenvSelectCached" }, -- Lazy-load if the command is used directly
  keys = { { "<leader>vs", "<cmd>VenvSelect<cr>", desc = "Select VirtualEnv" } }, -- Open picker on keymap
  opts = {
    options = {}, -- plugin-wide options
    search = {}, -- custom search definitions
  },
}
