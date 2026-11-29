-- Semantic <leader> group labels: press <leader> (Space) and pause to see
-- every available group and keybinding without memorizing rare commands.
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    spec = {
      { "<leader>c", group = "code", mode = { "n", "x" } },
      { "<leader>d", group = "debug", mode = { "n", "x" } },
      { "<leader>f", group = "find", mode = { "n", "x" } },
      { "<leader>g", group = "git", mode = { "n", "x" } },
      { "<leader>h", group = "harpoon" },
      { "<leader>l", group = "language", mode = { "n", "x" } },
      { "<leader>t", group = "test" },
      { "<leader>u", group = "ui / toggles" },
      { "<leader>x", group = "diagnostics / trouble" },
    },
  },
}