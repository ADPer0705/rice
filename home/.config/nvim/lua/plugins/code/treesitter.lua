-- Syntax parsing, AST-based indentation, sticky scope context, and structural textobjects.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    -- The `main` branch rewrite does not support lazy-loading; it must load at startup.
    lazy = false,
    build = ":TSUpdate",
    dependencies = { "nvim-treesitter/nvim-treesitter-context" },
    config = function()
      local parsers = {
        "lua", "luadoc", "luap", "vim", "vimdoc", "query",
        "python", "rust", "javascript", "typescript", "tsx", "jsdoc",
        "html", "css", "scss", "graphql", "regex",
        "bash", "c", "cpp", "java", "kotlin", "xml", "groovy",
        "yaml", "json", "toml", "markdown", "markdown_inline",
        "dockerfile", "sql",
        "go", "gomod", "gowork", "gosum",
      }

      require("nvim-treesitter").setup({})

      -- Install only what is missing so startup does not rebuild every parser
      local installed = require("nvim-treesitter.config").get_installed("parsers")
      local missing = vim.tbl_filter(function(p)
        return not vim.tbl_contains(installed, p)
      end, parsers)
      if #missing > 0 then
        require("nvim-treesitter").install(missing)
      end

      -- Enable Treesitter highlighting and indentation per buffer when a parser exists
      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          if pcall(vim.treesitter.start) then
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })

      require("treesitter-context").setup({
        max_lines = 3, -- sticky "which function/class am I in" header at the top
      })
    end,
  },
  {
    -- Structural motions & selections: vaf/dif (function), vac/cic (class), ]f/[f (jump functions)
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    init = function()
      -- Avoid built-in ftplugin keymap collisions
      vim.g.no_plugin_maps = true
    end,
    config = function()
      require("nvim-treesitter-textobjects").setup({
        select = {
          enable = true,
          lookahead = true,
        },
        move = {
          enable = true,
          set_jumps = true,
        },
      })

      local select = require("nvim-treesitter-textobjects.select")
      local move = require("nvim-treesitter-textobjects.move")

      local select_maps = {
        { "af", "@function.outer", "Outer function" },
        { "if", "@function.inner", "Inner function" },
        { "ac", "@class.outer", "Outer class" },
        { "ic", "@class.inner", "Inner class" },
        { "aa", "@parameter.outer", "Outer argument" },
        { "ia", "@parameter.inner", "Inner argument" },
      }
      for _, m in ipairs(select_maps) do
        vim.keymap.set({ "x", "o" }, m[1], function()
          select.select_textobject(m[2], "textobjects")
        end, { desc = m[3] })
      end

      -- Deliberately skip ]c/[c because gitsigns owns those for git hunks
      local move_maps = {
        { "]f", move.goto_next_start, "@function.outer", "Next function start" },
        { "[f", move.goto_previous_start, "@function.outer", "Prev function start" },
        { "]F", move.goto_next_end, "@function.outer", "Next function end" },
        { "[F", move.goto_previous_end, "@function.outer", "Prev function end" },
        { "]a", move.goto_next_start, "@parameter.inner", "Next argument" },
        { "[a", move.goto_previous_start, "@parameter.inner", "Prev argument" },
      }
      for _, m in ipairs(move_maps) do
        vim.keymap.set({ "n", "x", "o" }, m[1], function()
          m[2](m[3], "textobjects")
        end, { desc = m[4] })
      end
    end,
  },
}