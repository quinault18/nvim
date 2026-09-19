-- clangd formats via clang-format, which ignores Neovim's shiftwidth and uses
-- the project's .clang-format instead. Without a .clang-format it falls back to
-- the style in `--fallback-style`, which LazyVim sets to plain `llvm` (2-space
-- indent) -- that would undo the 4-space indent from after/ftplugin on save.
return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      local cmd = vim.tbl_get(opts, "servers", "clangd", "cmd")
      if not cmd then
        return
      end
      for i, arg in ipairs(cmd) do
        if type(arg) == "string" and arg:find("^%-%-fallback%-style=") then
          cmd[i] = "--fallback-style={BasedOnStyle: LLVM, IndentWidth: 4}"
          return
        end
      end
      table.insert(cmd, "--fallback-style={BasedOnStyle: LLVM, IndentWidth: 4}")
    end,
  },
}
