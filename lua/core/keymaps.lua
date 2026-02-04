-- Keymaps Configuration
-- General keybindings (LSP and plugin-specific keymaps are in their respective files)

local keymap = vim.keymap.set

-- Helper for cleaner keymap definitions
local function map(mode, lhs, rhs, desc)
  keymap(mode, lhs, rhs, { desc = desc, silent = true })
end

-- Window/Buffer Management
map("n", "<leader>fs", "<cmd>w<cr>", "Save file")
map("n", "<leader>bd", "<cmd>bdelete<cr>", "Close buffer")
map("n", "<leader>qa", "<cmd>qa<cr>", "Quit Neovim")
map("n", "<leader>sv", "<cmd>vsplit<cr>", "Vertical split")
map("n", "<leader>ss", "<cmd>split<cr>", "Horizontal split")

-- Navigate between splits with Ctrl+hjkl
map("n", "<C-h>", "<C-w>h", "Move to left split")
map("n", "<C-j>", "<C-w>j", "Move to lower split")
map("n", "<C-k>", "<C-w>k", "Move to upper split")
map("n", "<C-l>", "<C-w>l", "Move to right split")

-- Diagnostics
map("n", "<leader>e", vim.diagnostic.open_float, "Show diagnostic float")
map("n", "[d", vim.diagnostic.goto_prev, "Previous diagnostic")
map("n", "]d", vim.diagnostic.goto_next, "Next diagnostic")

-- Telescope keymaps
local telescope_ok, telescope_builtin = pcall(require, "telescope.builtin")
if telescope_ok then
  map("n", "<leader>tf", telescope_builtin.find_files, "Find files")
  map("n", "<leader>tg", telescope_builtin.live_grep, "Live grep")
  map("n", "<leader>tb", telescope_builtin.buffers, "Find buffers")
  map("n", "<leader>tr", telescope_builtin.oldfiles, "Recent files")
  map("n", "<leader>th", telescope_builtin.help_tags, "Help tags")
  map("n", "<leader>tp", telescope_builtin.diagnostics, "Problems/diagnostics")
  map("n", "<leader>td", telescope_builtin.lsp_document_symbols, "Document symbols")
  map("n", "<leader>tw", telescope_builtin.lsp_workspace_symbols, "Workspace symbols")
end

-- Oil file explorer
map("n", "<leader>fe", "<cmd>Oil<cr>", "File explorer (Oil)")
