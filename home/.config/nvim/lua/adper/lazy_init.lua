-- Bootstrap lazy.nvim: clone it into Neovim's data directory if not already installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
-- Add lazy.nvim to the front of runtimepath so `require("lazy")` resolves
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- Explicitly import each human-organized plugin category under lua/plugins/
  -- (lazy.nvim does not recursively auto-import subdirectories on its own)
  spec = {
    { import = "plugins.ui" },
    { import = "plugins.editing" },
    { import = "plugins.code" },
    { import = "plugins.git" },
    { import = "plugins.languages" },
  },
  -- Fallback colorscheme used when lazy installs plugins on first boot
  install = { colorscheme = { "rose-pine" } },
  checker = { enabled = false }, -- don't auto-check for updates on every startup
  -- Keep hot-reload disabled so editing ~/.config/nvim never reloads/crashes
  -- Neovim mid-edit. Apply config changes intentionally with :restart or :Lazy reload.
  change_detection = {
    enabled = false,
    notify = false,
  },
})
