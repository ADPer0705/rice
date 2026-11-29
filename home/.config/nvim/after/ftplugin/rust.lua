-- All Rust buffer-local keymaps live here under the unified <leader>l* ("language") namespace.
-- Tests are NOT here: neotest's <leader>t* keys already work in Rust via the
-- rustaceanvim adapter (see lua/plugins/code/neotest.lua).
--
-- Rust is space-indented. The global defaults already say this; restating it
-- keeps this file the single source of truth for Rust buffers.
vim.bo.expandtab = true
vim.bo.tabstop = 4
vim.bo.softtabstop = 4
vim.bo.shiftwidth = 4

local map = function(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { buffer = true, desc = desc })
end

-- rust-analyzer's grouped code actions. Grouping is a rust-analyzer extension
-- that vim.lsp.buf.code_action cannot render, overriding global <leader>ca.
map("<leader>ca", function() vim.cmd.RustLsp("codeAction") end, "Rust: code action (grouped)")

map("<leader>lr", function() vim.cmd.RustLsp("runnables") end, "Rust: run target")
map("<leader>lR", function() vim.cmd.RustLsp({ "runnables", bang = true }) end, "Rust: re-run last target")
map("<leader>ld", function() vim.cmd.RustLsp("debuggables") end, "Rust: debug target")
map("<leader>lD", function() vim.cmd.RustLsp("debug") end, "Rust: debug at cursor")
map("<leader>le", function() vim.cmd.RustLsp("explainError") end, "Rust: explain error")
map("<leader>lm", function() vim.cmd.RustLsp("expandMacro") end, "Rust: expand macro")
map("<leader>lj", function() vim.cmd.RustLsp("joinLines") end, "Rust: join lines")
map("<leader>lo", function() vim.cmd.RustLsp("openCargo") end, "Rust: open Cargo.toml")
map("<leader>lp", function() vim.cmd.RustLsp("parentModule") end, "Rust: parent module")

-- Override the global LSP hover with rust-analyzer's hover actions (run, impls,
-- references). Run it twice to enter the actions window.
map("K", function() vim.cmd.RustLsp({ "hover", "actions" }) end, "Rust: hover actions")
map("<leader>ch", function() vim.cmd.RustLsp({ "hover", "actions" }) end, "Rust: hover actions")
