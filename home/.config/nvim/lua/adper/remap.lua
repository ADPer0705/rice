-- Move selected lines up/down, re-indenting as they go (gv re-selects, = indents)
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Smooth mouse-like scrolling (3 lines per step, cursor stays centered; animated by snacks.scroll)
-- Unified on j (down) / k (up) so all vertical navigation uses the same two keys.
vim.keymap.set({ "n", "x" }, "<C-j>", "3jzz", { desc = "Scroll down (centered)" })
vim.keymap.set({ "n", "x" }, "<C-k>", "3kzz", { desc = "Scroll up (centered)" })

-- Keep cursor centered when jumping between search matches (zv opens any fold containing the match)
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Paste over a visual selection without clobbering the unnamed register ("_ is black hole)
vim.keymap.set("x", "<leader>p", [["_dP]], { desc = "Paste without overwriting register" })

-- Delete without overwriting the unnamed/clipboard register (<leader>D frees <leader>d for Debug)
vim.keymap.set({ "n", "v" }, "<leader>D", [["_d]], { desc = "Delete without yanking" })

-- Map Ctrl+c to Esc in Insert mode so InsertLeave autocmds (autosave, lint) still fire
vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("n", "Q", "<nop>") -- disable Ex mode, nobody means to hit this

-- Quickfix list navigation, centered on jump (matches ]d/[d and ]c/[c convention)
vim.keymap.set("n", "]q", "<cmd>cnext<CR>zz", { desc = "Next quickfix item" })
vim.keymap.set("n", "[q", "<cmd>cprev<CR>zz", { desc = "Prev quickfix item" })

-- Replace every occurrence of the word under the cursor; cursor lands mid-command
vim.keymap.set("n", "<leader>cw", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
  { desc = "Replace word under cursor" })

-- Make the current buffer's file executable (%)
vim.keymap.set("n", "<leader>ux", "<cmd>!chmod +x %<CR>", { silent = true, desc = "chmod +x current file" })

-- Move by wrapped screen lines on single j/k, but jump by real lines when given a count (e.g. 4j, 4k)
-- Uses "x" instead of "v" so Select mode (used by LuaSnip placeholders) still types literal j/k
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'",
  { expr = true, silent = true, desc = "Down (wrapped; real line with count)" })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'",
  { expr = true, silent = true, desc = "Up (wrapped; real line with count)" })

-- Reflow the current comment/paragraph block to textwidth, keeping the cursor in place
vim.keymap.set("n", "<leader>cq", "gwip", { desc = "Reflow comment block" })
