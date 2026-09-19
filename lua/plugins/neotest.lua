-- neotest core + language adapters are enabled via the extras in lazyvim.json:
--   test.core, lang.python, lang.rust, lang.clangd
-- Python (neotest-python) and Rust (rustaceanvim.neotest) adapters are wired up
-- automatically by their respective lang extras. C/C++ has no official LazyVim
-- extra, so it's configured here using neotest-ctest, which runs tests through
-- CTest and supports GoogleTest, Catch2, and doctest.
return {
  {
    "nvim-neotest/neotest",
    dependencies = {
      "orjangj/neotest-ctest",
    },
    opts = function(_, opts)
      opts.adapters = opts.adapters or {}
      table.insert(
        opts.adapters,
        require("neotest-ctest").setup({
          frameworks = { "gtest", "catch2", "doctest" },
        })
      )
    end,
    -- extra_args is honored by neotest-python (pytest args) and neotest-ctest
    -- (ctest args), but ignored by rustaceanvim.neotest -- Rust tests already
    -- run with --nocapture by default via rust-analyzer's runnables settings.
    -- stylua: ignore
    keys = {
      { "<leader>tc", function() require("neotest").run.run() end, desc = "Run Nearest (Neotest)" },
      { "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Run File (Neotest)" },
      { "<leader>to", function() require("neotest").output.open({ enter = true, auto_close = true }) end, desc = "Show Output (Neotest)" },
      { "<leader>ts", function() require("neotest").summary.toggle() end, desc = "Toggle Summary (Neotest)" },
      { "<leader>tS", function() require("neotest").run.stop() end, desc = "Stop (Neotest)" },
      {
        "<leader>tv",
        function()
          local defaults = {
            python = "-s -v",
            c = "--output-on-failure",
            cpp = "--output-on-failure",
          }
          vim.ui.input({ prompt = "Extra test args: ", default = defaults[vim.bo.filetype] or "" }, function(input)
            if not input then return end
            require("neotest").run.run({ extra_args = vim.split(input, "%s+", { trimempty = true }) })
          end)
        end,
        desc = "Run Nearest Verbose (Neotest)",
      },
    },
  },
}
