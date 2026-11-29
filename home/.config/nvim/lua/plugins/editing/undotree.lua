-- Visualizes persistent undo branches (undo history is stored on disk via set.lua).
return {
  "mbbill/undotree",
  keys = {
    { "<leader>uu", vim.cmd.UndotreeToggle, desc = "Toggle undotree" },
  },
}