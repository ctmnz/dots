-- Leader keys (must be set before lazy.nvim loads plugins)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- UI & navigation
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.updatetime = 250

-- Clipboard & completion menu
vim.opt.clipboard = "unnamedplus"
vim.opt.completeopt = { "menu", "menuone", "noselect", "popup" }

-- Default indentation (2 spaces; Go overrides this in after/ftplugin/go.lua)
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.softtabstop = 2

-- Search & persistence
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true
vim.opt.inccommand = "split"
vim.opt.undofile = true

-- Treesitter-based folding (open unfolded by default; toggle with `za`)
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true

-- Preserve custom highlights whenever a colorscheme loads
local hl_group = vim.api.nvim_create_augroup("UserCustomHighlights", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", {
  group = hl_group,
  callback = function()
    vim.api.nvim_set_hl(0, "Visual", { bg = "#505050", fg = "NONE" })
    vim.api.nvim_set_hl(0, "Search", { bg = "Green", fg = "White" })
  end,
})

-- Brief visual highlight when yanking text
local yank_group = vim.api.nvim_create_augroup("UserHighlightYank", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
  group = yank_group,
  callback = function()
    vim.hl.on_yank({ timeout = 150 })
  end,
})
