-- Python buffer-local settings and <leader>l* actions (venv & pytest debugging).
vim.bo.expandtab = true
vim.bo.tabstop = 4
vim.bo.softtabstop = 4
vim.bo.shiftwidth = 4

local function map(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { buffer = true, desc = desc })
end

map("n", "<leader>lv", "<cmd>VenvSelect<CR>", "Python: select virtualenv")
map("n", "<leader>lm", function() require("dap-python").test_method() end, "Python: debug test method")
map("n", "<leader>lc", function() require("dap-python").test_class() end, "Python: debug test class")
map("x", "<leader>ls", function() require("dap-python").debug_selection() end, "Python: debug selection")