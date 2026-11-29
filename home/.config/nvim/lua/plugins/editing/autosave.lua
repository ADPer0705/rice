-- Automatically saves named buffers on InsertLeave / TextChanged.
-- Works identically inside ~/.config/nvim too; lazy.nvim hot-reload stays
-- disabled in lua/adper/lazy_init.lua so editing config files won't crash nvim.
return {
  "okuuva/auto-save.nvim",
  cmd = "ASToggle",
  event = { "InsertLeave", "TextChanged" },
  keys = {
    { "<leader>ua", "<cmd>ASToggle<CR>", desc = "Toggle auto-save" },
  },
  opts = {
    condition = function(buf)
      -- Save any buffer backed by a real file path (skip unnamed scratch buffers)
      return vim.api.nvim_buf_get_name(buf) ~= ""
    end,
  },
}