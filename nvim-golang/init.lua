require("core.allinonemess")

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
vim.opt.rtp:prepend(lazypath)
require("lazy").setup({
  spec = {
    {"nvim-treesitter/nvim-treesitter", branch = 'master', lazy = false, build = ":TSUpdate"},
    {"folke/tokyonight.nvim", lazy = false, priority = 1000, opts = {}},
    {"ms-jpq/chadtree", branch = "chad", build = ":CHADdeps"},
    {"nvim-lualine/lualine.nvim", dependencies = { 'nvim-tree/nvim-web-devicons' }},
    {"nvim-telescope/telescope.nvim", tag = "v0.2.0", dependencies = { 'nvim-lua/plenary.nvim' }},
    {"chrisgrieser/nvim-origami", event = "VeryLazy", opts = {},
    init = function()
      vim.opt.foldlevel = 100
      vim.opt.foldlevelstart = 99

      vim.opt.fillchars = {
        foldopen = "↓",
        foldclose = "→",
        foldsep = " ",
      }

      vim.opt.foldcolumn = "1"
      vim.opt.statuscolumn = " %l%C "

      vim.keymap.set("n", "<CR>", "za", { noremap = true, silent = true })
    end,
  },
},
install = { colorscheme = { "habamax", "tokyonight" } },
checker = { enabled = true },
})

require("core.ts")
require("lualine").setup()

-- origami setup
-- default settings
require("origami").setup {
	useLspFoldsWithTreesitterFallback = {
		enabled = true,
		foldmethodIfNeitherIsAvailable = "indent", ---@type string|fun(bufnr: number): string
	},
	pauseFoldsOnSearch = true,
	foldtext = {
		enabled = true,
		padding = 3,
		lineCount = {
			template = "%d lines", -- `%d` is replaced with the number of folded lines
			hlgroup = "Comment",
		},
		diagnosticsCount = true, -- uses hlgroups and icons from `vim.diagnostic.config().signs`
		gitsignsCount = true, -- requires `gitsigns.nvim`
		disableOnFt = { "snacks_picker_input" }, ---@type string[]
	},
	autoFold = {
		enabled = true,
		kinds = { "comment", "imports" }, ---@type lsp.FoldingRangeKind[]
	},
	foldKeymaps = {
		setup = true, -- modifies `h`, `l`, `^`, and `$`
		closeOnlyOnFirstColumn = false, -- `h` and `^` only close in the 1st column
		scrollLeftOnCaret = false, -- `^` should scroll left (basically mapped to `0^`)
	},
}



vim.cmd("colorscheme tokyonight-night")
vim.cmd('lua vim.opt.clipboard = "unnamedplus"')
