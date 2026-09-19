-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Always format CMake files on save (via neocmakelsp's LSP formatter), even if
-- autoformat has been toggled off globally with <leader>uf.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("cmake_autoformat", { clear = true }),
  pattern = "cmake",
  callback = function(ev)
    vim.b[ev.buf].autoformat = true
  end,
})
