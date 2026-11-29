-- Language Server Protocol setup: Mason installs servers, nvim-lspconfig wires
-- capabilities and server settings, and LspAttach binds VSCode-style navigation,
-- call hierarchy, refactoring, and diagnostic keys under <leader>c* and <leader>x*.
return {
  {
    "williamboman/mason.nvim",
    config = function() require("mason").setup() end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "lua_ls",                 -- Lua & Neovim config (typed via lazydev.nvim)
        "basedpyright",           -- Python (Pylance-style types & inlay hints)
        "vtsls",                  -- JS/TS (VSCode's TypeScript server)
        "eslint",                 -- JS/TS ESLint diagnostics & auto-fix
        "html",                   -- Web: HTML
        "cssls",                  -- Web: CSS / SCSS / LESS
        "tailwindcss",            -- Web: Tailwind CSS IntelliSense
        "emmet_language_server",  -- Web: Emmet abbreviations
        "jsonls",                 -- JSON (+ SchemaStore)
        "yamlls",                 -- YAML (+ SchemaStore)
        "bashls",                 -- Bash / shell
        "clangd",                 -- C / C++
        "kotlin_language_server", -- Android: Kotlin
        "lemminx",                -- Android / general XML & manifests
        "gradle_ls",              -- Android: Gradle build scripts
      },
      -- rust-analyzer is owned by rustup (see lua/plugins/languages/rust.lua), not Mason.
      -- Exclude it so mason-lspconfig never starts a duplicate client.
      automatic_enable = { exclude = { "rust_analyzer" } },
    },
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "b0o/SchemaStore.nvim",
    },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      local schemastore = require("schemastore")

      local servers = {
        "lua_ls", "basedpyright", "vtsls", "eslint",
        "html", "cssls", "tailwindcss", "emmet_language_server",
        "jsonls", "yamlls", "bashls", "clangd",
        "kotlin_language_server", "lemminx", "gradle_ls",
        "gopls",
      }

      -- Wildcard default so rustaceanvim's rust-analyzer also inherits cmp's
      -- snippet-aware capabilities without going through nvim-lspconfig.
      vim.lsp.config("*", { capabilities = capabilities })

      vim.lsp.config.lua_ls = {
        settings = {
          Lua = {
            hint = { enable = true },
            -- lazydev.nvim supplies vim.*, Snacks.*, and plugin types automatically
            diagnostics = { globals = { "vim" } },
          },
        },
      }

      vim.lsp.config.basedpyright = {
        settings = {
          basedpyright = {
            analysis = {
              typeCheckingMode = "standard",
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "openFilesOnly",
            },
          },
        },
      }

      vim.lsp.config.vtsls = {
        settings = {
          complete_function_calls = true,
          vtsls = {
            enableMoveToFileCodeAction = true,
            autoUseWorkspaceTsdk = true,
          },
          typescript = {
            updateImportsOnFileMove = { enabled = "always" },
            inlayHints = {
              enumMemberValues = { enabled = true },
              functionLikeReturnTypes = { enabled = true },
              parameterNames = { enabled = "literals" },
              parameterTypes = { enabled = true },
              propertyDeclarationTypes = { enabled = true },
              variableTypes = { enabled = false },
            },
          },
          javascript = {
            updateImportsOnFileMove = { enabled = "always" },
            inlayHints = {
              enumMemberValues = { enabled = true },
              functionLikeReturnTypes = { enabled = true },
              parameterNames = { enabled = "literals" },
              parameterTypes = { enabled = true },
              propertyDeclarationTypes = { enabled = true },
              variableTypes = { enabled = false },
            },
          },
        },
      }

      vim.lsp.config.jsonls = {
        settings = {
          json = {
            schemas = schemastore.json.schemas(),
            validate = { enable = true },
          },
        },
      }

      vim.lsp.config.yamlls = {
        settings = {
          yaml = {
            -- Disable built-in store so SchemaStore.nvim handles schemas cleanly
            schemaStore = { enable = false, url = "" },
            schemas = schemastore.yaml.schemas(),
          },
        },
      }

      -- gopls is used from ~/go/bin (system install); it is intentionally NOT
      -- in mason-lspconfig's list so Mason never shadows your copy.
      vim.lsp.config.gopls = {
        settings = {
          gopls = {
            gofumpt = true, -- keep gopls output consistent with conform's gofumpt
            -- staticcheck lives in golangci-lint (see lua/plugins/code/lint.lua)
            -- so findings are not duplicated; gopls contributes analyses below.
            staticcheck = false,
            usePlaceholders = true,
            completeUnimported = true,
            analyses = {
              nilness = true,
              unusedparams = true,
              unusedwrite = true,
              useany = true,
            },
            hints = {
              assignVariableTypes = true,
              compositeLiteralFields = true,
              compositeLiteralTypes = true,
              constantValues = true,
              functionTypeParameters = true,
              parameterNames = true,
              rangeVariableTypes = true,
            },
            codelenses = {
              gc_details = false,
              generate = true,
              regenerate_cgo = true,
              run_govulncheck = true,
              test = true,
              tidy = true,
              upgrade_dependency = true,
              vendor = true,
            },
            directoryFilters = { "-.git", "-.vscode", "-.idea", "-node_modules" },
          },
        },
      }

      vim.lsp.enable(servers)

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
        callback = function(event)
          local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
          end

          local ft = vim.bo[event.buf].filetype

          -- Enable inlay hints automatically for Rust; toggle in any language via <leader>uh
          if ft == "rust" then
            vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
          end
          map("n", "<leader>uh", function()
            local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf })
            vim.lsp.inlay_hint.enable(not enabled, { bufnr = event.buf })
          end, "Toggle inlay hints")

          -- Code navigation & call hierarchy (<leader>c* + standard g* jumps)
          map("n", "gd", function() Snacks.picker.lsp_definitions() end, "Go to definition")
          map("n", "<leader>cd", function() Snacks.picker.lsp_definitions() end, "Go to definition")
          map("n", "gD", function() Snacks.picker.lsp_declarations() end, "Go to declaration")
          map("n", "<leader>cD", function() Snacks.picker.lsp_declarations() end, "Go to declaration")
          map("n", "gI", function() Snacks.picker.lsp_implementations() end, "Go to implementation")
          map("n", "<leader>ci", function() Snacks.picker.lsp_implementations() end, "Go to implementation")
          map("n", "gy", function() Snacks.picker.lsp_type_definitions() end, "Go to type definition")
          map("n", "<leader>ct", function() Snacks.picker.lsp_type_definitions() end, "Go to type definition")
          map("n", "<leader>cR", function() Snacks.picker.lsp_references() end, "Find references / usages")
          map("n", "<leader>cI", function() Snacks.picker.lsp_incoming_calls() end, "Incoming calls")
          map("n", "<leader>cO", function() Snacks.picker.lsp_outgoing_calls() end, "Outgoing calls")
          map("n", "<leader>cs", function() Snacks.picker.lsp_workspace_symbols() end, "Workspace symbols")

          -- Refactoring & CodeLens
          map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
          map("n", "<leader>cL", vim.lsp.codelens.run, "Run CodeLens")
          map("i", "<C-h>", vim.lsp.buf.signature_help, "Signature help")

          -- Rust owns K, <leader>ch, and <leader>ca via after/ftplugin/rust.lua (RustLsp)
          if ft ~= "rust" then
            map("n", "K", vim.lsp.buf.hover, "Hover documentation")
            map("n", "<leader>ch", vim.lsp.buf.hover, "Hover documentation")
            map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
          end

          -- Diagnostics (<leader>x* + ]d/[d)
          map("n", "<leader>xd", vim.diagnostic.open_float, "Line diagnostic float")
          map("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end, "Next diagnostic")
          map("n", "<leader>xn", function() vim.diagnostic.jump({ count = 1 }) end, "Next diagnostic")
          map("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end, "Prev diagnostic")
          map("n", "<leader>xp", function() vim.diagnostic.jump({ count = -1 }) end, "Prev diagnostic")
        end,
      })
    end,
  },
}