-- Project linting, separate from LSP language diagnostics.
-- go -> golangci-lint, sh/bash -> shellcheck, python -> ruff, kotlin -> ktlint.
-- gopls's own `staticcheck` is disabled in lua/plugins/code/lsp.lua so findings
-- are not duplicated; gopls still contributes its distinct `analyses`.
return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPost", "BufNewFile", "InsertLeave" },
  config = function()
    local lint = require("lint")
    lint.linters_by_ft = {
      go = { "golangcilint" },
      sh = { "shellcheck" },
      bash = { "shellcheck" },
      python = { "ruff" },
      kotlin = { "ktlint" },
    }

    vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
      callback = function()
        require("lint").try_lint()
      end,
    })
  end,
}