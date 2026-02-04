-- Neovim Configuration
-- Entry point that bootstraps lazy.nvim and loads core settings

-- Bootstrap lazy.nvim plugin manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    lazyrepo,
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Load core Neovim options before plugins
require("core.options")

-- Set leader key before loading plugins (must be before lazy.nvim setup)
vim.g.mapleader = ","
vim.g.maplocalleader = ","

-- Setup lazy.nvim with plugins from lua/plugins/ directory
require("lazy").setup({
  spec = {
    { import = "plugins" },
  },
  -- Use habamax as fallback colorscheme during install
  install = { colorscheme = { "habamax" } },
  -- Check for plugin updates periodically
  checker = { enabled = true },
})

-- Load keymaps after plugins are loaded
require("core.keymaps")
