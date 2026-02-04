-- Oil.nvim Configuration
-- File explorer that lets you edit your filesystem like a buffer

return {
  {
    "stevearc/oil.nvim",
    lazy = false, -- Recommended by oil.nvim docs
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      -- Show hidden files by default
      view_options = {
        show_hidden = true,
      },
      -- Use default keymaps inside oil buffer
      -- Common ones: <CR> to select, - to go up, g? for help
    },
  },
}
