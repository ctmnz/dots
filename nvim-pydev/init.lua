-- Leader keys (must be set before plugins and keymaps)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Core options
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"
-- WSL clipboard fallback (uses win32yank.exe automatically if installed)
if vim.fn.has("wsl") == 1 and vim.fn.executable("win32yank.exe") == 0 then
  vim.g.clipboard = {
    name = "WslClipboard",
    copy = {
      ["+"] = "clip.exe",
      ["*"] = "clip.exe",
    },
    paste = {
      ["+"] = 'powershell.exe -NoLogo -NoProfile -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
      ["*"] = 'powershell.exe -NoLogo -NoProfile -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
    },
    cache_enabled = 0,
  }
end
vim.opt.undofile = true
vim.opt.cmdheight = 1
vim.opt.timeoutlen = 500
vim.opt.updatetime = 250
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Default indentation (2 spaces; Neovim's built-in python ftplugin sets 4 spaces for .py files)
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true

-- Native completion (Neovim 0.12)
vim.opt.completeopt = { "menu", "menuone", "noselect", "popup", "fuzzy" }
vim.o.autocomplete = true

-- Folding & statuscolumn (preserves signs, relative numbers, and fold indicators)
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldcolumn = "2"
vim.opt.fillchars = {
  foldopen = "↓",
  foldclose = "→",
  foldsep = " ",
}
vim.opt.statuscolumn = "%s%=%{v:virtnum ? '' : (v:relnum ? v:relnum : v:lnum)} %C "

-- Colorscheme & diagnostic highlights
local function set_diagnostic_highlights()
  vim.api.nvim_set_hl(0, "DiagnosticError", { fg = "#ff6666", bold = true })
  vim.api.nvim_set_hl(0, "DiagnosticWarn", { fg = "#ffb86c" })
  vim.api.nvim_set_hl(0, "DiagnosticInfo", { fg = "#8be9fd" })
  vim.api.nvim_set_hl(0, "DiagnosticHint", { fg = "#50fa7b" })
  vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { undercurl = true, sp = "#ff6666" })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("custom_highlights", { clear = true }),
  callback = set_diagnostic_highlights,
})
vim.cmd.colorscheme("retrobox")

-- Plugins (Neovim 0.12 vim.pack)
vim.pack.add({
  -- Treesitter & structural textobjects
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", version = "main" },
  -- LSP & Mason
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  -- Python tooling (venv, debugging, testing, REPL)
  "https://github.com/linux-cultist/venv-selector.nvim",
  "https://github.com/mfussenegger/nvim-dap",
  "https://github.com/mfussenegger/nvim-dap-python",
  "https://github.com/nvim-neotest/nvim-nio",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-neotest/neotest",
  "https://github.com/nvim-neotest/neotest-python",
  "https://github.com/Vigemus/iron.nvim",
  -- Editing, Git, search/replace, UI & navigation
  "https://github.com/echasnovski/mini.nvim",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/MagicDuck/grug-far.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/chrisgrieser/nvim-origami",
  "https://github.com/ms-jpq/chadtree",
}, { confirm = false })

-- Treesitter highlighting (install parsers with :TSInstall python toml yaml json markdown)
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end,
})

-- Treesitter textobjects (main branch)
require("nvim-treesitter-textobjects").setup({
  select = { lookahead = true },
  move = { set_jumps = true },
})

local ts_select = require("nvim-treesitter-textobjects.select")
local ts_move = require("nvim-treesitter-textobjects.move")

vim.keymap.set({ "x", "o" }, "af", function() ts_select.select_textobject("@function.outer", "textobjects") end, { desc = "Outer function" })
vim.keymap.set({ "x", "o" }, "if", function() ts_select.select_textobject("@function.inner", "textobjects") end, { desc = "Inner function" })
vim.keymap.set({ "x", "o" }, "ac", function() ts_select.select_textobject("@class.outer", "textobjects") end, { desc = "Outer class" })
vim.keymap.set({ "x", "o" }, "ic", function() ts_select.select_textobject("@class.inner", "textobjects") end, { desc = "Inner class" })
vim.keymap.set({ "x", "o" }, "aa", function() ts_select.select_textobject("@parameter.outer", "textobjects") end, { desc = "Outer argument" })
vim.keymap.set({ "x", "o" }, "ia", function() ts_select.select_textobject("@parameter.inner", "textobjects") end, { desc = "Inner argument" })

vim.keymap.set({ "n", "x", "o" }, "]f", function() ts_move.goto_next_start("@function.outer", "textobjects") end, { desc = "Next function start" })
vim.keymap.set({ "n", "x", "o" }, "[f", function() ts_move.goto_previous_start("@function.outer", "textobjects") end, { desc = "Prev function start" })
vim.keymap.set({ "n", "x", "o" }, "]F", function() ts_move.goto_next_end("@function.outer", "textobjects") end, { desc = "Next function end" })
vim.keymap.set({ "n", "x", "o" }, "[F", function() ts_move.goto_previous_end("@function.outer", "textobjects") end, { desc = "Prev function end" })
vim.keymap.set({ "n", "x", "o" }, "]c", function() ts_move.goto_next_start("@class.outer", "textobjects") end, { desc = "Next class start" })
vim.keymap.set({ "n", "x", "o" }, "[c", function() ts_move.goto_previous_start("@class.outer", "textobjects") end, { desc = "Prev class start" })
vim.keymap.set({ "n", "x", "o" }, "]C", function() ts_move.goto_next_end("@class.outer", "textobjects") end, { desc = "Next class end" })
vim.keymap.set({ "n", "x", "o" }, "[C", function() ts_move.goto_previous_end("@class.outer", "textobjects") end, { desc = "Prev class end" })

-- LSP servers (basedpyright + ruff for Python, lua_ls for Neovim config)
local lsp_servers = {
  basedpyright = {
    cmd = { "basedpyright-langserver", "--stdio" },
    filetypes = { "python" },
    root_markers = {
      "pyproject.toml",
      "setup.py",
      "setup.cfg",
      "requirements.txt",
      "Pipfile",
      "pyrightconfig.json",
      ".git",
    },
    settings = {
      basedpyright = {
        analysis = {
          typeCheckingMode = "standard", -- Use "strict" for stricter type checking
          autoSearchPaths = true,
          useLibraryCodeForTypes = true,
          diagnosticMode = "workspace",
          inlayHints = {
            variableTypes = true,
            callArgumentNames = true,
            functionReturnTypes = true,
            genericTypes = true,
          },
        },
      },
    },
  },
  ruff = {
    cmd = { "ruff", "server" },
    filetypes = { "python" },
    root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
  },
  lua_ls = {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = { ".luarc.json", ".luarc.jsonc", ".stylua.toml", "stylua.toml", ".git" },
    settings = {
      Lua = {
        workspace = {
          library = vim.api.nvim_get_runtime_file("lua", true),
        },
      },
    },
  },
}

for server, config in pairs(lsp_servers) do
  vim.lsp.config(server, config)
end

require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = vim.tbl_keys(lsp_servers),
})

vim.lsp.enable(vim.tbl_keys(lsp_servers))

-- LSP attach: completion, Ruff organize-imports + format on save, and buffer-local keymaps
-- Built-in Neovim 0.12 defaults: K, grr, gra, grn, gri, grt, gO, <C-s>
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp_attach", { clear = true }),
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if not client then
      return
    end

    if client.name == "ruff" then
      -- Let basedpyright provide hover docs
      client.server_capabilities.hoverProvider = false

      -- Organize imports + format on save with Ruff
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = vim.api.nvim_create_augroup("ruff_format_" .. ev.buf, { clear = true }),
        buffer = ev.buf,
        callback = function()
          local params = {
            textDocument = vim.lsp.util.make_text_document_params(ev.buf),
            range = {
              start = { line = 0, character = 0 },
              ["end"] = { line = vim.api.nvim_buf_line_count(ev.buf), character = 0 },
            },
            context = { only = { "source.organizeImports" }, diagnostics = {} },
          }
          local res = client:request_sync("textDocument/codeAction", params, 1000, ev.buf)
          for _, action in ipairs(res and res.result or {}) do
            if action.edit then
              vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
            elseif action.command then
              client:exec_cmd(action.command, { bufnr = ev.buf })
            end
          end
          vim.lsp.buf.format({ bufnr = ev.buf, id = client.id, async = false, timeout_ms = 1000 })
        end,
      })
    end

    if client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end

    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, silent = true, desc = desc })
    end

    map("n", "gd", vim.lsp.buf.definition, "Go to definition")
    map("n", "grd", vim.lsp.buf.definition, "Go to definition")
    map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
    map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
    map("n", "grf", function() vim.lsp.buf.format({ async = true }) end, "Format buffer")
    map("n", "<C-k>", vim.lsp.buf.signature_help, "Signature help")
    map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
    map("n", "<leader>q", function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }), { bufnr = ev.buf })
    end, "Toggle inlay hints")
  end,
})

-- Diagnostics
vim.diagnostic.config({
  virtual_text = {
    prefix = "●",
    spacing = 2,
    severity = { min = vim.diagnostic.severity.WARN },
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "",
      [vim.diagnostic.severity.WARN] = "",
      [vim.diagnostic.severity.INFO] = "",
      [vim.diagnostic.severity.HINT] = "",
    },
  },
  underline = { severity = { min = vim.diagnostic.severity.ERROR } },
  update_in_insert = false,
  severity_sort = true,
  float = {
    source = true,
    border = "single",
    header = " Diagnostics ",
    format = function(diagnostic)
      return string.format("[%s] %s", diagnostic.source or "LSP", diagnostic.message)
    end,
  },
})

-- Virtual environment selector (uses fzf-lua + fd)
require("venv-selector").setup({
  options = { picker = "fzf-lua" },
})
vim.keymap.set("n", "<leader>v", "<cmd>VenvSelect<CR>", { desc = "Select Python venv" })

-- Python debugging (nvim-dap + nvim-dap-python)
local dap = require("dap")
local dap_widgets = require("dap.ui.widgets")
local mason_debugpy = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python"
local dap_python_cmd = vim.fn.executable(mason_debugpy) == 1 and mason_debugpy
  or (vim.fn.executable("uv") == 1 and "uv" or "python3")
require("dap-python").setup(dap_python_cmd)

vim.keymap.set("n", "<leader>db", function() dap.toggle_breakpoint() end, { desc = "Debug: toggle breakpoint" })
vim.keymap.set("n", "<leader>dc", function() dap.continue() end, { desc = "Debug: continue/start" })
vim.keymap.set("n", "<leader>di", function() dap.step_into() end, { desc = "Debug: step into" })
vim.keymap.set("n", "<leader>do", function() dap.step_over() end, { desc = "Debug: step over" })
vim.keymap.set("n", "<leader>dO", function() dap.step_out() end, { desc = "Debug: step out" })
vim.keymap.set("n", "<leader>dr", function() dap.repl.toggle() end, { desc = "Debug: toggle REPL" })
vim.keymap.set("n", "<leader>dk", function() dap_widgets.hover() end, { desc = "Debug: inspect variable" })
vim.keymap.set("n", "<leader>dx", function() dap.terminate() end, { desc = "Debug: terminate" })

-- Python test runner (neotest + neotest-python)
local neotest = require("neotest")
neotest.setup({
  adapters = {
    require("neotest-python")({
      runner = "pytest",
      dap = { justMyCode = false },
    }),
  },
})

vim.keymap.set("n", "<leader>tt", function() neotest.run.run() end, { desc = "Test: run nearest" })
vim.keymap.set("n", "<leader>tf", function() neotest.run.run(vim.fn.expand("%")) end, { desc = "Test: run file" })
vim.keymap.set("n", "<leader>td", function() neotest.run.run({ strategy = "dap" }) end, { desc = "Test: debug nearest" })
vim.keymap.set("n", "<leader>to", function() neotest.output.open({ enter = true }) end, { desc = "Test: show output" })
vim.keymap.set("n", "<leader>ts", function() neotest.summary.toggle() end, { desc = "Test: toggle summary" })

-- Interactive Python REPL (iron.nvim)
require("iron.core").setup({
  config = {
    scratch_repl = true,
    repl_definition = {
      python = {
        command = function()
          local venv = os.getenv("VIRTUAL_ENV")
          if venv and vim.fn.executable(venv .. "/bin/python") == 1 then
            return { venv .. "/bin/python" }
          end
          return { "python3" }
        end,
        format = require("iron.fts.common").bracketed_paste_python,
        env = { PYTHON_BASIC_REPL = "1" }, -- Required for Python 3.13+
      },
    },
    repl_open_cmd = require("iron.view").bottom(15),
  },
  keymaps = {
    toggle_repl = "<leader>ir",
    send_motion = "<leader>is",
    visual_send = "<leader>is",
    send_line = "<leader>il",
    send_file = "<leader>if",
    clear = "<leader>ic",
    exit = "<leader>iq",
    interrupt = "<leader>i<space>",
  },
  ignore_blank_lines = true,
})

-- Editing helpers (auto-pairs & surround)
require("mini.pairs").setup()
require("mini.surround").setup()

-- Git signs & hunk actions
require("gitsigns").setup({
  on_attach = function(bufnr)
    local gs = require("gitsigns")
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
    end

    map("n", "]h", function() gs.nav_hunk("next") end, "Next git hunk")
    map("n", "[h", function() gs.nav_hunk("prev") end, "Prev git hunk")
    map({ "n", "v" }, "<leader>hs", gs.stage_hunk, "Stage hunk")
    map({ "n", "v" }, "<leader>hr", gs.reset_hunk, "Reset hunk")
    map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
    map("n", "<leader>hb", gs.blame_line, "Blame line")
  end,
})

-- Project-wide search & replace
require("grug-far").setup()
vim.keymap.set("n", "<leader>sr", "<cmd>GrugFar<CR>", { desc = "Search and replace" })
vim.keymap.set("v", "<leader>sr", function() require("grug-far").with_visual_selection() end, { desc = "Search and replace selection" })

-- Statusline
require("lualine").setup()

-- Fuzzy finder
local fzf = require("fzf-lua")
fzf.setup()

-- Smart folding (nvim-origami)
require("origami").setup({
  keepFoldsOnJump = false,
  useLspFoldsWithTreesitterFallback = {
    enabled = true,
    foldmethodIfNeitherIsAvailable = "indent",
  },
  pauseFoldsOnSearch = true,
  foldtext = {
    enabled = true,
    lineCount = { template = "%d lines", hlgroup = "Comment" },
    diagnosticsCount = true,
    gitsignsCount = true,
  },
  autoFold = {
    enabled = true,
    kinds = { "comment", "imports" },
  },
  foldKeymaps = {
    setup = true,
    closeOnlyOnFirstColumn = false,
    scrollLeftOnCaret = false,
  },
})

-- General & plugin keymaps
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { silent = true, desc = "Clear search highlight" })
vim.keymap.set("n", "g?", vim.diagnostic.open_float, { silent = true, desc = "Show line diagnostics" })
vim.keymap.set("n", "<leader><CR>", "za", { silent = true, desc = "Toggle fold" })

-- Completion menu navigation
vim.keymap.set("i", "<Tab>", function()
  return vim.fn.pumvisible() == 1 and "<C-n>" or "<Tab>"
end, { expr = true, silent = true, desc = "Next completion item" })
vim.keymap.set("i", "<S-Tab>", function()
  return vim.fn.pumvisible() == 1 and "<C-p>" or "<S-Tab>"
end, { expr = true, silent = true, desc = "Previous completion item" })

-- Fzf-lua
vim.keymap.set("n", "<leader>ff", function() fzf.files() end, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", function() fzf.live_grep() end, { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", function() fzf.buffers() end, { desc = "Find buffers" })
vim.keymap.set("n", "<leader>fs", function() fzf.lsp_document_symbols() end, { desc = "Document symbols" })
vim.keymap.set("n", "<leader>fS", function() fzf.lsp_workspace_symbols() end, { desc = "Workspace symbols" })
vim.keymap.set("n", "<leader>fd", function() fzf.diagnostics_workspace() end, { desc = "Workspace diagnostics" })
vim.keymap.set("n", "<leader>fr", function() fzf.resume() end, { desc = "Resume last search" })

-- CHADtree
vim.keymap.set("n", "<leader>e", "<cmd>CHADopen<CR>", { desc = "Toggle CHADtree" })
vim.keymap.set("n", "<leader>E", "<cmd>CHADopen --always-focus<CR>", { desc = "Focus CHADtree" })

-- Auto-close CHADtree when it is the last remaining window (so :q / :wq exits immediately)
vim.api.nvim_create_autocmd("WinClosed", {
  group = vim.api.nvim_create_augroup("chadtree_auto_close", { clear = true }),
  callback = function()
    vim.schedule(function()
      local wins = vim.tbl_filter(function(win)
        return vim.api.nvim_win_get_config(win).relative == ""
      end, vim.api.nvim_tabpage_list_wins(0))
      if #wins == 1 and vim.bo[vim.api.nvim_win_get_buf(wins[1])].filetype == "CHADTree" then
        local ok, err = pcall(vim.cmd, "quit")
        if not ok then
          vim.notify(err, vim.log.levels.ERROR)
        end
      end
    end)
  end,
})
