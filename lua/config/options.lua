-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

opt.shiftwidth = 4 -- Size of an indent
opt.tabstop = 4 -- Number of spaces tabs count for
opt.softtabstop = 4 -- Number of spaces tabs count for while editing
opt.expandtab = true -- Use spaces instead of tabs

-- UI polish
opt.winborder = "rounded" -- rounded borders on all floating windows (nvim 0.11+)
opt.cursorline = true
opt.scrolloff = 8 -- keep context around the cursor
opt.sidescrolloff = 8
opt.pumblend = 10 -- slight transparency on popup menus
opt.winblend = 10 -- ...and floating windows
opt.pumheight = 12
opt.fillchars:append({ eob = " ", fold = " ", foldopen = "▾", foldclose = "▸", foldsep = " " })
opt.conceallevel = 2 -- needed for rendered markdown (hides link/emphasis markers)
