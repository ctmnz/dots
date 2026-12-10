require("core.options")
require("core.keymaps")
require("core.lsp")

-- Neovim 0.12 removed `opts.all = false` compatibility in vim.treesitter.query,
-- which breaks nvim-treesitter's `master` branch directives (e.g. markdown injections
-- in LSP completion/hover popups). Unwrap capture node lists for legacy handlers.
if vim.fn.has("nvim-0.12") == 1 then
  local query = vim.treesitter.query

  local function wrap_legacy_handler(handler)
    return function(match, pattern, source, predicate, metadata)
      local unwrapped = {}
      for id, nodes in pairs(match) do
        unwrapped[id] = type(nodes) == "table" and nodes[#nodes] or nodes
      end
      return handler(unwrapped, pattern, source, predicate, metadata)
    end
  end

  local orig_add_directive = query.add_directive
  query.add_directive = function(name, handler, opts)
    if type(opts) == "table" and opts.all == false then
      handler = wrap_legacy_handler(handler)
    end
    return orig_add_directive(name, handler, opts)
  end

  local orig_add_predicate = query.add_predicate
  query.add_predicate = function(name, handler, opts)
    if type(opts) == "table" and opts.all == false then
      handler = wrap_legacy_handler(handler)
    end
    return orig_add_predicate(name, handler, opts)
  end
end

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
local uv = vim.uv or vim.loop
if not uv.fs_stat(lazypath) then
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
    {
      "folke/tokyonight.nvim",
      lazy = false,
      priority = 1000,
      opts = {},
      config = function(_, opts)
        require("tokyonight").setup(opts)
        vim.cmd.colorscheme("tokyonight-night")
      end,
    },
    {
      "nvim-treesitter/nvim-treesitter",
      branch = "master",
      lazy = false,
      build = ":TSUpdate",
      config = function()
        require("core.treesitter")
      end,
    },
    { "ms-jpq/chadtree", branch = "chad", build = ":CHADdeps" },
    {
      "nvim-lualine/lualine.nvim",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      opts = {},
    },
    {
      "nvim-telescope/telescope.nvim",
      tag = "v0.2.0",
      dependencies = { "nvim-lua/plenary.nvim" },
    },
  },
  install = { colorscheme = { "habamax", "tokyonight" } },
  checker = { enabled = true },
})
