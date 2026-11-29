-- Web development extras: JSON/YAML schema catalog (used by jsonls/yamlls in
-- lua/plugins/code/lsp.lua) and live inline color swatches (hex/rgb/hsl/Tailwind).
return {
  {
    "b0o/SchemaStore.nvim",
    lazy = true,
  },
  {
    "brenoprata10/nvim-highlight-colors",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      enable_tailwind = true,
    },
  },
}