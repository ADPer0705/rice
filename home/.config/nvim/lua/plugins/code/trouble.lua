-- Diagnostics, quickfix, and symbol outline drawer with keyboard-first navigation (no mouse needed).
return {
  "folke/trouble.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  cmd = "Trouble",
  opts = {
    -- Auto-focus the Trouble drawer on open so you can navigate immediately without a mouse
    focus = true,
    keys = {
      -- Step directly from item to item with j/k; <CR> jumps to code, o jumps & closes, q closes
      j = "next",
      k = "prev",
    },
  },
  keys = {
    { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Diagnostics (Trouble)" },
    { "<leader>xq", "<cmd>Trouble qflist toggle<CR>", desc = "Quickfix (Trouble)" },
    { "<leader>co", "<cmd>Trouble symbols toggle<CR>", desc = "Symbols outline (Trouble)" },
  },
}