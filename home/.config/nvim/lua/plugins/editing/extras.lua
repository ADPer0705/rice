-- Secret cloaking for .env files (toggleable when you want to edit) plus
-- a small morale animation.
return {
  {
    -- Masks secret values in .env-style files on open; use <leader>uc to
    -- uncloak/re-cloak the buffer or <leader>up to peek a single line.
    "laytan/cloak.nvim",
    event = "BufReadPre",
    cmd = { "CloakToggle", "CloakEnable", "CloakDisable", "CloakPreviewLine" },
    keys = {
      { "<leader>uc", "<cmd>CloakToggle<CR>", desc = "Toggle .env cloak" },
      { "<leader>up", "<cmd>CloakPreviewLine<CR>", desc = "Preview cloaked line" },
    },
    opts = {
      enabled = true,
      cloak_character = "*",
      patterns = {
        { file_pattern = { ".env*", "*.env" }, cloak_pattern = "=.+" },
      },
    },
  },
  {
    -- Purely cosmetic: collapses the current buffer into a Rule 110 / rain automaton.
    "eandrju/cellular-automaton.nvim",
    cmd = "CellularAutomaton",
    keys = {
      { "<leader>ur", "<cmd>CellularAutomaton make_it_rain<CR>", desc = "Make it rain (fun)" },
    },
  },
}