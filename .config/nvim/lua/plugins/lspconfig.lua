return {
  'neovim/nvim-lspconfig',
  dependencies = {
    'hrsh7th/cmp-nvim-lsp',
    'adoyle-h/lsp-toggle.nvim',
  },
  lazy = true,
  config = function()
    local cmp_nvim_lsp = require('cmp_nvim_lsp')
    -- Use an on_attach function to only map the following keys
    -- after the language server attaches to the current buffer
    local def_mappings = true;
    local on_attach = function(_, bufnr)
      -- Mappings.
      -- See `:help vim.lsp.*` for documentation on any of the below functions
      local map = function(lhs, rhs, desc)
        vim.keymap.set('n', lhs, rhs, { silent = true, buffer = bufnr, desc = desc })
      end

      map('H', vim.diagnostic.open_float, 'Diagnostic float')
      map('[d', function() vim.diagnostic.jump({ count = -1, float = true }) end, 'Prev diagnostic')
      map(']d', function() vim.diagnostic.jump({ count = 1, float = true }) end, 'Next diagnostic')
      map('<leader>q', vim.diagnostic.setloclist, 'Diagnostics to loclist')

      map('gs', function() vim.lsp.buf.signature_help({ border = "rounded" }) end, 'Signature help')
      map('gD', vim.lsp.buf.declaration, 'Go to declaration')
      map('gd', vim.lsp.buf.definition, 'Go to definition')
      map('K', function() vim.lsp.buf.hover({ border = "rounded" }) end, 'Hover')
      map('gi', vim.lsp.buf.implementation, 'Go to implementation')
      map('<space>D', vim.lsp.buf.type_definition, 'Go to type definition')
      map('<space>rn', vim.lsp.buf.rename, 'Rename symbol')
      map('<leader>ca', vim.lsp.buf.code_action, 'Code action')
      map('gr', vim.lsp.buf.references, 'References')
      map('<space>f', function() vim.lsp.buf.format({ async = true }) end, 'Format buffer')

      if def_mappings then
        vim.keymap.del('n', 'grt')
        vim.keymap.del('n', 'gri')
        vim.keymap.del('n', 'gra')
        vim.keymap.del('x', 'gra')
        vim.keymap.del('n', 'grr')
        vim.keymap.del('n', 'grn')
        vim.keymap.del('n', 'grx')
        def_mappings = false
      end
    end

    -- Set up lspconfig.
    local capabilities = cmp_nvim_lsp.default_capabilities()

    vim.lsp.config("clangd", {
      capabilities = capabilities,
      on_attach = on_attach,
      settings = {
        filetypes = { "c", "cpp" },
        inlineHints = {
          enable = false,
        },
        diagnostics = {
          enable = false
        },
      },
    })

    vim.lsp.config("pyright", {
      capabilities = capabilities,
      on_attach = on_attach,
      settings = {
        filetypes = { "py", "python", "pyc" },
        inlineHints = {
          enable = false,
        },
        diagnostics = {
          enable = false
        },
      },
    })


    vim.lsp.config("lua_ls", {
      capabilities = capabilities,
      on_attach = on_attach,
      settings = { -- custom settings for lua
        Lua = {
          -- make the language server recognize "vim" global
          diagnostics = {
            enable = true,
            globals = { 'vim' },
          },
          workspace = {
            -- make language server aware of runtime files
            library = {
              [vim.fn.expand("$VIMRUNTIME")] = true,
              [vim.fn.stdpath("config")] = true,
            },
          },
          completions = {
            displayContext = true,
          },
          hint = {
            enable = true,
          }
        },
      },
    })

    vim.lsp.config("rust_analyzer", {
      capabilities = capabilities,
      on_attach = on_attach,
      settings = {
        filetypes = { "rust" },
        -- inlineHints = {
        --   enable = false,
        -- },
        -- diagnostics = {
        --   enable = false
        -- },
      },
    })

    vim.lsp.config("gopls", {
      capabilities = capabilities,
      on_attach = on_attach,
      settings = {
        cmd = {
          "gopls",
        },
        filetypes = {
          "go", "gomod", "gowork", "gotmpl"
        },
      },
    })

    -- vim.lsp.config("cmake", {
    --   capabilities = capabilities,
    --   on_attach = on_attach,
    --   settings = {
    --     cmd = {
    --       "cmake-language-server",
    --     },
    --     filetypes = {
    --       "cmake",
    --     },
    --     init_options = {
    --       buildDirectory = "build",
    --     },
    --     single_file_support = true,
    --   },
    -- })

    vim.lsp.config("kotlin_lsp", {
      capabilities = capabilities,
      on_attach = on_attach,
      settings = {
        filetypes = { "kotlin", "kt" },
      },
    })

    vim.lsp.enable("pyright", true)
    vim.lsp.enable("clangd", true)
    vim.lsp.enable("rust_analyzer", true)
    vim.lsp.enable("gopls", true)
    vim.lsp.enable("cmake", true)
    vim.lsp.enable("lua_ls", true)
    -- vim.lsp.enable("ts_ls")
    vim.lsp.enable("kotlin_lsp", true)

    -- some settings
    vim.diagnostic.config({ virtual_text = false })
  end
}
