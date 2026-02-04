-- LSP Configuration
-- Mason for server management, vim.lsp.config/enable for Neovim 0.11+

return {
  -- Mason: LSP server installer and manager
  {
    "mason-org/mason.nvim",
    lazy = false,
    opts = {
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },

  -- nvim-lspconfig provides default configs for vim.lsp.config
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = {
      "mason-org/mason.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      -- Set capabilities for ALL servers (from nvim-cmp)
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      -- Go: gopls
      -- Install via :Mason -> gopls
      vim.lsp.config("gopls", {
        settings = {
          gopls = {
            analyses = {
              unusedparams = true,
            },
            staticcheck = true,
          },
        },
      })

      -- Rust: rust-analyzer
      -- Install via :Mason -> rust-analyzer
      vim.lsp.config("rust_analyzer", {
        settings = {
          ["rust-analyzer"] = {
            checkOnSave = {
              command = "clippy",
            },
          },
        },
      })

      -- Erlang: erlang_ls
      -- Install via :Mason -> erlang-ls
      -- Uses default config, no custom settings needed

      -- Elixir: elixir-ls
      -- Install via :Mason -> elixir-ls
      vim.lsp.config("elixirls", {
        cmd = { "elixir-ls" },
      })

      -- Lua: lua_ls (for editing Neovim config)
      -- Install via :Mason -> lua-language-server
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            runtime = {
              version = "LuaJIT",
            },
            diagnostics = {
              globals = { "vim" },
            },
            workspace = {
              library = vim.api.nvim_get_runtime_file("", true),
              checkThirdParty = false,
            },
            telemetry = {
              enable = false,
            },
          },
        },
      })

      -- Enable all configured LSP servers
      vim.lsp.enable({
        "gopls",
        "rust_analyzer",
        "erlangls",
        "elixirls",
        "lua_ls",
      })

      -- Configure diagnostic display
      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })

      -- LSP keybindings (buffer-local, only when LSP attaches)
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", {}),
        callback = function(ev)
          local opts = function(desc)
            return { buffer = ev.buf, desc = desc, silent = true }
          end

          -- Navigation
          vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, opts("Go to definition"))
          vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, opts("Go to references"))
          vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, opts("Go to implementation"))

          -- Documentation
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts("Hover documentation"))
          vim.keymap.set("n", "<leader>sk", vim.lsp.buf.signature_help, opts("Signature help"))

          -- Refactoring
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts("Rename symbol"))
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts("Code actions"))

          -- Formatting
          vim.keymap.set("n", "<leader>bf", function()
            vim.lsp.buf.format({ async = true })
          end, opts("Format buffer"))
        end,
      })
    end,
  },
}
