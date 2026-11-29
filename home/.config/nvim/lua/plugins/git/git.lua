-- Git tooling unified under <leader>g*: inline gutter hunks (gitsigns),
-- interactive stage/commit/branch/stash UI (neogit), multi-file diff review
-- (diffview), and raw Git porcelain (fugitive).
return {
  -- Inline hunk signs in the gutter, live, for whatever changed the file
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      signs = {
        add = { text = "+" },
        change = { text = "~" },
        delete = { text = "_" },
      },
    },
    config = function(_, opts)
      local gitsigns = require("gitsigns")
      gitsigns.setup(opts)

      -- Keep vimdiff ]c/[c behavior when inside a diff split
      vim.keymap.set("n", "]c", function()
        if vim.wo.diff then return "]c" end
        vim.schedule(function() gitsigns.next_hunk() end)
        return "<Ignore>"
      end, { expr = true, desc = "Next git hunk" })

      vim.keymap.set("n", "[c", function()
        if vim.wo.diff then return "[c" end
        vim.schedule(function() gitsigns.prev_hunk() end)
        return "<Ignore>"
      end, { expr = true, desc = "Prev git hunk" })

      -- Hunk & buffer actions
      vim.keymap.set("n", "<leader>gn", function() gitsigns.next_hunk() end, { desc = "Next git hunk" })
      vim.keymap.set("n", "<leader>gN", function() gitsigns.prev_hunk() end, { desc = "Prev git hunk" })
      vim.keymap.set("n", "<leader>gp", gitsigns.preview_hunk, { desc = "Preview hunk" })
      vim.keymap.set("n", "<leader>ga", gitsigns.stage_hunk, { desc = "Stage hunk (accept)" })
      vim.keymap.set("x", "<leader>ga", function()
        gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, { desc = "Stage selected lines" })
      vim.keymap.set("n", "<leader>gr", gitsigns.reset_hunk, { desc = "Reset hunk (reject)" })
      vim.keymap.set("x", "<leader>gr", function()
        gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, { desc = "Reset selected lines" })
      vim.keymap.set("n", "<leader>gA", gitsigns.stage_buffer, { desc = "Stage entire file" })
      vim.keymap.set("n", "<leader>gR", gitsigns.reset_buffer, { desc = "Reset entire file" })
      vim.keymap.set("n", "<leader>gu", gitsigns.undo_stage_hunk, { desc = "Undo stage hunk" })
      vim.keymap.set("n", "<leader>gb", gitsigns.blame_line, { desc = "Blame current line" })
      vim.keymap.set("n", "<leader>gt", gitsigns.toggle_current_line_blame, { desc = "Toggle inline blame" })
    end,
  },

  -- Magit-style interactive Git UI (stage, commit, amend, branch, stash, push/pull)
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
    },
    cmd = "Neogit",
    opts = {
      integrations = {
        diffview = true,
        snacks = true,
      },
    },
    keys = {
      { "<leader>gg", "<cmd>Neogit<CR>", desc = "Git UI (Neogit)" },
    },
  },

  -- Full review-panel-style diff view against HEAD/any ref
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<CR>", desc = "Diff view: working tree vs HEAD" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", desc = "Diff view: current file history" },
      { "<leader>gq", "<cmd>DiffviewClose<CR>", desc = "Close diff view" },
    },
  },

  -- Git porcelain (:Git status, :Git blame, :Gdiffsplit, staging from a buffer)
  {
    "tpope/vim-fugitive",
    keys = {
      { "<leader>gs", vim.cmd.Git, desc = "Git status (fugitive)" },
    },
  },
}