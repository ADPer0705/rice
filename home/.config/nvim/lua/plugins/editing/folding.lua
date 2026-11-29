-- VSCode-style folding: tree-sitter fold ranges (indent as the fallback),
-- a fold column with carets, and a floating preview of a folded region.
--
-- This is the one plugin allowed to own fold state. Do not add
-- 'foldmethod'/'foldexpr' settings anywhere else: ufo drives folding
-- through 'foldmethod=manual' and would fight a second fold provider.

--- Render folded lines as `<highlighted header> 󰁂 <line_count>` instead of a bare ellipsis.
local function fold_virt_text_handler(virtText, lnum, endLnum, width, truncate)
  local newVirtText = {}
  local suffix = (" 󰁂 %d"):format(endLnum - lnum)
  local sufWidth = vim.fn.strdisplaywidth(suffix)
  local targetWidth = width - sufWidth
  local curWidth = 0

  for _, chunk in ipairs(virtText) do
    local chunkText, hlGroup = chunk[1], chunk[2]
    local chunkWidth = vim.fn.strdisplaywidth(chunkText)

    if targetWidth > curWidth + chunkWidth then
      table.insert(newVirtText, chunk)
      curWidth = curWidth + chunkWidth
    else
      chunkText = truncate(chunkText, targetWidth - curWidth)
      table.insert(newVirtText, { chunkText, hlGroup })
      chunkWidth = vim.fn.strdisplaywidth(chunkText)
      -- truncate() may return less than requested; pad so the suffix lines up
      if curWidth + chunkWidth < targetWidth then
        suffix = suffix .. (" "):rep(targetWidth - curWidth - chunkWidth)
      end
      break
    end
  end

  table.insert(newVirtText, { suffix, "MoreMsg" })
  return newVirtText
end

return {
  "kevinhwang91/nvim-ufo",
  event = "VeryLazy",
  dependencies = { "kevinhwang91/promise-async" },

  -- Fold options have to exist before ufo attaches to the first buffer.
  init = function()
    vim.o.foldcolumn = "auto"    -- fold gutter only appears when folds exist
    vim.o.foldlevel = 99         -- ufo works via 'foldmethod=manual'; a small
    vim.o.foldlevelstart = 99    -- value would re-close folds after edits
    vim.o.foldenable = true      -- everything open, like VSCode's default
    vim.opt.fillchars:append({
      fold = " ",
      foldopen = "",
      foldclose = "",
      foldsep = " ",
      foldinner = " ",
    })
  end,

  opts = {
    -- Reuse the folds.scm queries already installed with nvim-treesitter;
    -- indent only handles buffers that have no parser.
    provider_selector = function()
      return { "treesitter", "indent" }
    end,
    fold_virt_text_handler = fold_virt_text_handler,
  },

  config = function(_, opts)
    local ufo = require("ufo")
    ufo.setup(opts)

    -- za / zo / zc / zj / zk / zi stay stock Vim. ufo requires zR and zM to be
    -- remapped: the built-ins change 'foldlevel', and ufo's next fold update
    -- would undo that. zr/zm get the same aliases so they cannot silently
    -- fall back to that behavior.
    local keymaps = {
      { "zR", ufo.openAllFolds, "Folds: open all" },
      { "zM", ufo.closeAllFolds, "Folds: close all" },
      { "zr", ufo.openAllFolds, "Folds: open all (alias)" },
      { "zm", ufo.closeAllFolds, "Folds: close all (alias)" },
      { "zp", ufo.peekFoldedLinesUnderCursor, "Folds: peek under cursor" },
    }
    for _, km in ipairs(keymaps) do
      vim.keymap.set("n", km[1], km[2], { desc = km[3] })
    end
  end,
}