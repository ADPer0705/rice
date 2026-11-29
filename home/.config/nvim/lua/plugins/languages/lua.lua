-- Lua & Neovim config intelligence: gives lua_ls full typed completion and
-- hover docs for vim.*, Snacks.*, and all installed lazy.nvim plugins.
return {
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
        { path = "snacks.nvim", words = { "Snacks" } },
      },
    },
  },
}