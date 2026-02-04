-- Colorscheme configuration
-- Loads the custom "gayfox" theme

return {
  {
    "gayfox",
    dir = vim.fn.stdpath("config") .. "/colors",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd("colorscheme gayfox")
    end,
  },
}
