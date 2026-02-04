return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require('nvim-treesitter.config').setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
        ensure_installed = { "go", "gomod", "gosum", "rust", "lua", "vim", "vimdoc" },
        highlight = { enable = true },
        indent = { enable = true },
      })

      -- Auto-start treesitter highlighting for all filetypes with parsers installed
      vim.api.nvim_create_autocmd('FileType', {
        pattern = { 'go', 'gomod', 'gosum', 'rust', 'lua', 'vim', 'vimdoc' },
        callback = function() vim.treesitter.start() end,
      })
    end,
  },
}
