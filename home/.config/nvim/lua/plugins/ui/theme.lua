-- Colorscheme and statusline grouped together so the visual theme stays consistent.
return {
  {
    "rose-pine/neovim",
    name = "rose-pine",
    priority = 1000, -- load before other UI plugins so there is no flash of default colors
    config = function()
      require("rose-pine").setup({
        styles = { bold = true, italic = true, transparency = false },
      })
      vim.cmd.colorscheme("rose-pine-moon")
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      -- One shared statusline across all splits using the matching rose-pine theme
      options = { theme = "rose-pine", globalstatus = true },
    },
  },
}