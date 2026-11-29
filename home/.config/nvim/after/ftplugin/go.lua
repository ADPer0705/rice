-- All Go buffer-local keymaps live here under the unified <leader>l* ("language") namespace.
-- Go is tab-indented (gofmt), so opt out of the global expandtab=true.
vim.bo.expandtab = false
vim.bo.tabstop = 4
vim.bo.softtabstop = 4
vim.bo.shiftwidth = 4

local map = function(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { buffer = true, desc = desc })
end

-- Imports (gopls code action; the single mechanism for organizing imports)
map("<leader>li", function()
  vim.lsp.buf.code_action({
    apply = true,
    context = { only = { "source.organizeImports" }, diagnostics = {} },
  })
end, "Go: organize imports (gopls)")

-- Generation / refactors (gopher.nvim -> gomodifytags/impl/iferr/gotests)
map("<leader>la", "<cmd>GoTagAdd json<CR>", "Go: add json struct tags")
map("<leader>lr", "<cmd>GoTagRm json<CR>", "Go: remove json struct tags")
map("<leader>le", "<cmd>GoIfErr<CR>", "Go: generate if err != nil")
map("<leader>lI", "<cmd>GoImpl<CR>", "Go: generate interface impl")
map("<leader>lj", "<cmd>GoJson<CR>", "Go: JSON to Go type")
map("<leader>lt", "<cmd>GoTestAdd<CR>", "Go: generate tests")
map("<leader>lc", "<cmd>GoCmt<CR>", "Go: generate doc comment")
map("<leader>lg", "<cmd>GoGenerate<CR>", "Go: run go generate")
