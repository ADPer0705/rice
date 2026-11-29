-- Core text-editing ergonomics: commenting, auto-closing pairs/tags, surrounds,
-- fast on-screen jumps, TODO highlights, and per-project session persistence.
return {
  {
    "numToStr/Comment.nvim",
    -- gcc to comment a line, gc in visual mode, gcap for a paragraph, etc.
    opts = {},
  },
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },
  {
    -- Automatically close and rename HTML/JSX/TSX/XML tags via Treesitter
    "windwp/nvim-ts-autotag",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
  },
  {
    "kylechui/nvim-surround",
    -- cs"' to change surrounding " to ', ysiw) to wrap a word in (), ds( to delete it
    version = "*",
    event = "VeryLazy",
    opts = {},
  },
  {
    -- Jump anywhere visible on screen with 2-character labels (mouse replacement)
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter select" },
    },
  },
  {
    -- Highlight TODO/FIXME/HACK/BUG/NOTE comments and browse them project-wide
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
    keys = {
      { "]t", function() require("todo-comments").jump_next() end, desc = "Next TODO comment" },
      { "[t", function() require("todo-comments").jump_prev() end, desc = "Prev TODO comment" },
      { "<leader>ft", function() require("todo-comments.snacks").pick() end, desc = "Find TODOs" },
      { "<leader>xt", "<cmd>Trouble todo toggle<CR>", desc = "TODOs (Trouble)" },
    },
  },
  {
    -- Automatically save open buffers/splits per project directory
    "folke/persistence.nvim",
    event = "BufReadPre",
    opts = {},
    keys = {
      { "<leader>us", function() require("persistence").load() end, desc = "Restore project session" },
      { "<leader>uS", function() require("persistence").select() end, desc = "Select project session" },
    },
  },
}