return {
  "neovim/nvim-lspconfig",
  dependencies = {
    { "folke/lazydev.nvim", ft = "lua", opts = {} },
    "hrsh7th/nvim-cmp",
    "hrsh7th/cmp-nvim-lsp",
    "b0o/SchemaStore.nvim",
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
  },
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = {
        "yamlls",
        "dockerls",
        "docker_compose_language_service",
      },
    })

    local capabilities = vim.tbl_deep_extend(
      "force",
      vim.lsp.protocol.make_client_capabilities(),
      require("cmp_nvim_lsp").default_capabilities()
    )
    capabilities.textDocument.completion.completionItem.snippetSupport = true
    capabilities.textDocument.completion.completionItem.resolveSupport = {
      properties = { "documentation", "detail", "additionalTextEdits" }
    }
    local on_attach = function(client, bufnr)
      local opts = { noremap = true, silent = true, buffer = bufnr }
      local map = vim.keymap.set
      map("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", opts)
      map("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<CR>", opts)
      map("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", opts)
      map("n", "gt", "<cmd>lua vim.lsp.buf.type_definition()<CR>", opts)
      map("n", "gr", "<cmd>lua vim.lsp.buf.references()<CR>", opts)
      map("n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>", opts)
      map("n", "gK", "<cmd>lua vim.lsp.buf.signature_help()<CR>", opts)
      map("n", "<leader>rn", "<cmd>lua vim.lsp.buf.rename()<CR>", opts)
      map("n", "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>", opts)
      map("x", "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>", opts)
      map("n", "<leader>cf", "<cmd>lua vim.lsp.buf.format({ async = true })<CR>", opts)
      map("n", "<leader>dn", "<cmd>lua vim.diagnostic.goto_next()<CR>", opts)
      map("n", "<leader>dp", "<cmd>lua vim.diagnostic.goto_prev()<CR>", opts)
      if client.server_capabilities.semanticTokensProvider then
        local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(bufnr))
        if ok and stats and stats.size > 50000 then
          client.server_capabilities.semanticTokensProvider = nil
        end
      end
    end

    local servers = {
      lua_ls = {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace = {
              library = vim.api.nvim_get_runtime_file("", true),
              checkThirdParty = false,
              maxPreload = 1000,
              preloadFileSize = 20000,
            },
            telemetry = { enable = false },
            hint = { enable = false },
          },
        },
      },
      pyright = {
        settings = {
          python = {
            analysis = {
              typeCheckingMode = "basic",
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "openFilesOnly",
            },
          },
        },
      },
      jdtls = {
        settings = {
          java = {
            eclipse = { downloadSources = true },
            maven = { downloadSources = true },
            implementationsCodeLens = { enabled = true },
            referencesCodeLens = { enabled = true },
            references = { includeDecompiledSources = true },
            format = {
              enabled = true,
              settings = { profile = "GoogleStyle" },
            },
            saveActions = { organizeImports = true },
            signatureHelp = { enabled = true },
            contentProvider = "fernflower",
          },
        },
        init_options = {
          bundles = {},
          extendedClientCapabilities = {
            resolveCodeLensOnSave = true,
            classFileContentsSupport = true,
          },
        },
      },
      hls = {
        filetypes = { "haskell", "lhaskell", "cabal" },
        settings = {
          haskell = {
            hlintOn = true,
            maxCompletions = 40,
            formatOnImportOn = true,
            formattingProvider = "fourmolu",
          },
        },
      },
      ts_ls = {
        settings = {
          typescript = {
            tsserver = { maxTsServerMemory = 4096 },
            suggest = { completeFunctionCalls = false },
            updateImportsOnFileMove = { enabled = "never" },
          },
        },
        init_options = {
          preferences = {
            disableSuggestions = false,
            quotePreference = "single",
            importModuleSpecifierPreference = "relative",
          },
        },
      },
      html = {
        filetypes = { "html" },
        init_options = { provideFormatter = true },
        settings = {
          html = {
            format = { wrapLineLength = 120, unformatted = "code,pre,em,strong,span" },
            hover = { documentation = true, references = true },
          },
        },
      },
      cssls = {
        settings = {
          css = { validate = true, lint = { unknownAtRules = "ignore" } },
          scss = { validate = true },
          less = { validate = true },
        },
      },
      yamlls = {
        settings = {
          yaml = {
            schemaStore = {
              enable = false,
              url = "",
            },
            schemas = require("schemastore").yaml.schemas(),
          },
        },
      },
      dockerls = {},
      docker_compose_language_service = {},
    }
    vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(
      vim.lsp.handlers.hover,
      { border = "rounded", max_width = 80, max_height = 20, focusable = false }
    )
    vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(
      vim.lsp.handlers.signature_help,
      { border = "rounded", focusable = false }
    )

    for name, server_config in pairs(servers) do
      vim.lsp.config(name, vim.tbl_deep_extend("force", {
        cmd = server_config.cmd,
        filetypes = server_config.filetypes,
        root_markers = server_config.root_markers,
        single_file_support = server_config.single_file_support,
        on_attach = on_attach,
        capabilities = capabilities,
        settings = server_config.settings,
        init_options = server_config.init_options,
        flags = {
          debounce_text_changes = 700,
          allow_incremental_sync = true,
        },
      }, server_config or {}))
      vim.lsp.enable(name)
    end
  end,
}
