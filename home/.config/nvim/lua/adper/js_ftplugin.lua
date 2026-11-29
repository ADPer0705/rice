-- Shared buffer-local setup for JavaScript, TypeScript, JSX, and TSX.
-- Invoked by after/ftplugin/{javascript,typescript,javascriptreact,typescriptreact}.lua.
local M = {}

local function run_vtsls_command(command)
  local clients = vim.lsp.get_clients({ bufnr = 0, name = "vtsls" })
  if #clients == 0 then
    vim.notify("vtsls is not attached to this buffer", vim.log.levels.WARN)
    return
  end
  clients[1]:exec_cmd({
    title = command,
    command = command,
    arguments = { vim.api.nvim_buf_get_name(0) },
  }, { bufnr = 0 })
end

--- Apply 2-space indentation and bind JS/TS <leader>l* actions on the current buffer.
function M.setup()
  vim.bo.expandtab = true
  vim.bo.tabstop = 2
  vim.bo.softtabstop = 2
  vim.bo.shiftwidth = 2

  local function map(lhs, rhs, desc)
    vim.keymap.set("n", lhs, rhs, { buffer = true, desc = desc })
  end

  map("<leader>li", function() run_vtsls_command("_typescript.organizeImports") end, "JS/TS: organize imports")
  map("<leader>lm", function() run_vtsls_command("typescript.addMissingImports") end, "JS/TS: add missing imports")
  map("<leader>lu", function() run_vtsls_command("typescript.removeUnusedImports") end, "JS/TS: remove unused imports")
  map("<leader>ls", function()
    local clients = vim.lsp.get_clients({ bufnr = 0, name = "vtsls" })
    if #clients == 0 then
      vim.notify("vtsls is not attached to this buffer", vim.log.levels.WARN)
      return
    end
    local params = vim.lsp.util.make_position_params(0, clients[1].offset_encoding)
    clients[1]:exec_cmd({
      title = "Go to source definition",
      command = "typescript.goToSourceDefinition",
      arguments = { params.textDocument.uri, params.position },
    }, { bufnr = 0 })
  end, "JS/TS: go to source definition")
  map("<leader>lf", function()
    if vim.fn.exists(":LspEslintFixAll") == 2 then
      vim.cmd("LspEslintFixAll")
    else
      vim.lsp.buf.code_action({
        apply = true,
        context = { only = { "source.fixAll.eslint" }, diagnostics = {} },
      })
    end
  end, "JS/TS: ESLint fix all")
end

return M