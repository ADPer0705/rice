-- Enable Neovim's built-in Lua module bytecode cache for faster startup
vim.loader.enable()

-- Disable legacy built-in netrw; snacks.explorer handles file/directory browsing
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Hybrid line numbers: absolute on current line, relative everywhere else
vim.opt.nu = true
vim.opt.relativenumber = true

-- Indentation: 4 spaces by default (overridden per-filetype in after/ftplugin/)
vim.opt.tabstop = 4        -- visual width of a literal tab character
vim.opt.softtabstop = 4    -- spaces inserted/deleted per Tab/Backspace in Insert mode
vim.opt.shiftwidth = 4     -- spaces per indent level (>>, <<, =)
vim.opt.expandtab = true   -- insert spaces instead of literal tabs
vim.opt.smartindent = true -- basic C-like auto-indent (treesitter indentexpr overrides when active)

-- Line wrapping
vim.opt.wrap = true      -- visually wrap long lines
vim.opt.linebreak = true -- wrap at word boundaries instead of mid-word
vim.opt.textwidth = 80   -- comment hard-wrap column (also used by gq / gw)

-- Hard-wrap only comments while typing (not code). Re-applied per filetype
-- because built-in ftplugins can reset formatoptions.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("CommentWrapOptions", { clear = true }),
  callback = function()
    vim.opt_local.formatoptions:remove("t") -- don't auto-wrap code
    vim.opt_local.formatoptions:append("cqj") -- wrap comments, allow gq, strip leaders on J
  end,
})

-- Sync unnamed register with the OS system clipboard (+)
vim.opt.clipboard = "unnamedplus"

-- persistent undo across sessions instead of swap/backup files
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

-- Search behavior
vim.opt.hlsearch = false  -- don't keep all matches highlighted after pressing Enter
vim.opt.incsearch = true  -- highlight matches incrementally while typing

-- UI & gutter
vim.opt.termguicolors = true              -- 24-bit RGB terminal colors
vim.opt.scrolloff = 8                     -- keep at least 8 lines visible above/below cursor
vim.opt.signcolumn = "yes"                -- always reserve sign gutter so text doesn't shift
vim.opt.isfname:append("@-@")             -- treat '@' as part of filenames (e.g. for `gf`)

vim.opt.updatetime = 50    -- idle delay (ms) before CursorHold fires (default: 4000ms)
vim.opt.colorcolumn = "80,100" -- rulers: 80 (comments), 100 (code)
