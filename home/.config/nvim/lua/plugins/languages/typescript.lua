-- JS/TS extras: inline npm dependency versions and interactive upgrades inside
-- package.json. Buffer-local <leader>l* keys live via lua/adper/js_ftplugin.lua.
return {
  {
    "vuki656/package-info.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    event = "BufRead package.json",
    opts = {},
  },
}