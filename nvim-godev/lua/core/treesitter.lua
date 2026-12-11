local disabled_langs = {
  c = true,
  rust = true,
}

require("nvim-treesitter.configs").setup({
  ensure_installed = {
    "c",
    "go",
    "gomod",
    "gowork",
    "gosum",
    "gotmpl",
    "lua",
    "vim",
    "vimdoc",
    "query",
    "markdown",
    "markdown_inline",
  },
  sync_install = false,
  auto_install = true,
  ignore_install = { "javascript" },

  highlight = {
    enable = true,
    disable = function(lang, buf)
      if disabled_langs[lang] then
        return true
      end
      local max_filesize = 100 * 1024 -- 100 KB
      local uv = vim.uv or vim.loop
      local ok, stats = pcall(uv.fs_stat, vim.api.nvim_buf_get_name(buf))
      if ok and stats and stats.size > max_filesize then
        return true
      end
      return false
    end,
    additional_vim_regex_highlighting = false,
  },

  -- Use Neovim's built-in filetype indent (e.g. GoIndent); nvim-treesitter's
  -- legacy `master` indent module breaks on Neovim 0.12 and unclosed Go blocks.
  indent = {
    enable = false,
  },

  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection = "<C-Space>",
      node_incremental = "<C-Space>",
      scope_incremental = false,
      node_decremental = "<BS>",
    },
  },
})
