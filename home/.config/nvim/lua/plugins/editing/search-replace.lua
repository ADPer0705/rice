-- Project-wide Find & Replace UI backed by ripgrep (VSCode Ctrl+Shift+H equivalent).
-- Complements <leader>cr (semantic LSP rename) and <leader>cw (single-file replace).
return {
  "MagicDuck/grug-far.nvim",
  cmd = "GrugFar",
  opts = {},
  keys = {
    { "<leader>fr", function() require("grug-far").open() end, desc = "Find & replace (project)" },
    {
      "<leader>fR",
      function() require("grug-far").open({ prefills = { search = vim.fn.expand("<cword>") } }) end,
      mode = "n",
      desc = "Find & replace word (project)",
    },
    {
      "<leader>fR",
      function() require("grug-far").with_visual_selection() end,
      mode = "x",
      desc = "Find & replace selection (project)",
    },
  },
}