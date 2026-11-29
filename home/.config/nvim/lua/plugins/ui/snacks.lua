-- UI workspace suite: file explorer, fuzzy pickers, smooth scrolling, terminal,
-- zen mode, inline media rendering, and toast notifications.
return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    -- Render images, SVGs, and PDFs inline in buffers/markdown and in hover floats
    image = {
      enabled = true,
      doc = {
        enabled = true,
        inline = true,
        float = true,
      },
      formats = {
        "png", "jpg", "jpeg", "gif", "webp", "avif",
        "svg",
        "pdf",
      },
    },

    zen = { enabled = true },
    terminal = { enabled = true },
    -- Smooth mouse-like scroll animation (pairs with 3jzz/3kzz in remap.lua)
    scroll = { enabled = true },
    -- VSCode/JetBrains-style vertical indent guides and active scope highlight
    indent = { enabled = true },

    explorer = {
      enabled = true,
      replace_netrw = true, -- built-in netrw is also disabled in lua/adper/set.lua
    },
    picker = {
      enabled = true,
      sources = {
        explorer = {
          hidden = true,
          ignored = true,
        },
      },
    },

    -- Skip heavy LSP/Treesitter work on huge text files (> 1.5 MiB), but never
    -- block media/PDF files so snacks.image can still preview them.
    bigfile = {
      enabled = true,
      size = 1.5 * 1024 * 1024,
      ft = function(ctx)
        local media_exts = {
          "svg", "png", "jpg", "jpeg", "gif", "webp", "avif", "ico", "bmp", "tiff",
          "mp4", "mkv", "webm", "mov", "avi", "flv", "wmv", "m4v",
          "mp3", "wav", "flac", "ogg", "m4a", "pdf",
        }
        local ext = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(ctx.buf), ":e"):lower()
        if vim.tbl_contains(media_exts, ctx.ft) or vim.tbl_contains(media_exts, ext) then
          return false
        end
      end,
    },

    notifier = { enabled = true },
    quickfix = { enabled = true },
    words = { enabled = true },
  },
  keys = {
    -- Explorer (focus-only: focuses if already open instead of closing it)
    {
      "<leader>e",
      function()
        for _, picker in ipairs(Snacks.picker.get({ source = "explorer" })) do
          if picker:is_focused() then
            return
          else
            picker:focus()
            return
          end
        end
        Snacks.explorer()
      end,
      desc = "Focus file explorer",
    },

    -- Find pickers (<leader>f*)
    { "<leader>ff", function() Snacks.picker.files({ hidden = true, ignored = true }) end, desc = "Find files (all)" },
    { "<leader>fg", function() Snacks.picker.git_files() end, desc = "Find git files" },
    { "<C-p>",      function() Snacks.picker.git_files() end, desc = "Find git files" },
    { "<leader>fs", function() Snacks.picker.grep() end, desc = "Find string (grep)" },
    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Find open buffers" },
    { "<leader>fh", function() Snacks.picker.help() end, desc = "Find help tags" },
    { "<leader>fd", function() Snacks.picker.diagnostics() end, desc = "Find diagnostics" },
    { "<leader>fS", function() Snacks.picker.lsp_symbols() end, desc = "Find file symbols" },

    -- UI toggles & Git pickers/browser
    { "<leader>uz", function() Snacks.zen() end, desc = "Toggle Zen mode" },
    { "<leader>ut", function() Snacks.terminal() end, desc = "Toggle floating terminal" },
    { "<C-\\>",     function() Snacks.terminal() end, desc = "Toggle floating terminal", mode = { "n", "t" } },
    { "<leader>un", function() Snacks.notifier.show_history() end, desc = "Notification history" },
    { "<leader>gB", function() Snacks.gitbrowse() end, desc = "Open line in browser" },
    { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git log" },
    { "<leader>gc", function() Snacks.picker.git_branches() end, desc = "Git branches" },
    { "<leader>gS", function() Snacks.picker.git_stash() end, desc = "Git stash" },
  },
}