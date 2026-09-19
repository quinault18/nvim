return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          layout = {
            preset = "sidebar",
            layout = {
              position = "right", -- Moves the explorer sidebar to the right
            },
          },
        },
      },
    },
    terminal = {
      win = {
        position = "float",
        width = 0.8,
        height = 0.8,
      },
    },
  },
}
