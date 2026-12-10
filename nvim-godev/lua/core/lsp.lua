-- Diagnostics display
vim.diagnostic.config({
  virtual_text = {
    prefix = "●",
    spacing = 2,
    severity = {
      min = vim.diagnostic.severity.WARN,
    },
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "",
      [vim.diagnostic.severity.WARN] = "",
      [vim.diagnostic.severity.INFO] = "",
      [vim.diagnostic.severity.HINT] = "",
    },
  },
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    source = true,
    border = "single",
    header = " Diagnostics ",
    format = function(diagnostic)
      if diagnostic.source then
        return string.format("[%s] %s", diagnostic.source, diagnostic.message)
      end
      return diagnostic.message
    end,
  },
})

-- Organize Go imports via gopls before formatting on save
local function organize_go_imports(client, bufnr)
  local params = vim.lsp.util.make_range_params(0, client.offset_encoding or "utf-16")
  params.context = { only = { "source.organizeImports" } }

  local result = client:request_sync("textDocument/codeAction", params, 1500, bufnr)
  if not result or not result.result then
    return
  end

  for _, action in ipairs(result.result) do
    if action.edit then
      vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding or "utf-16")
    end
    if action.command then
      client:exec_cmd(action.command, { bufnr = bufnr })
    end
  end
end

-- Shared augroups (created once so attaching to new buffers never clears older ones)
local lsp_attach_group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true })
local lsp_format_group = vim.api.nvim_create_augroup("UserLspFormatting", { clear = true })
local lsp_highlight_group = vim.api.nvim_create_augroup("UserLspDocumentHighlight", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
  group = lsp_attach_group,
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then
      return
    end

    -- Format (and organize imports for gopls) on save
    if client:supports_method("textDocument/formatting") then
      vim.api.nvim_clear_autocmds({ group = lsp_format_group, buffer = bufnr })
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = lsp_format_group,
        buffer = bufnr,
        callback = function()
          if client.name == "gopls" then
            organize_go_imports(client, bufnr)
          end
          vim.lsp.buf.format({
            bufnr = bufnr,
            id = client.id,
            timeout_ms = 1500,
          })
        end,
      })
    end

    -- Highlight symbol references under cursor on CursorHold
    if client:supports_method("textDocument/documentHighlight") then
      vim.api.nvim_clear_autocmds({ group = lsp_highlight_group, buffer = bufnr })
      vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
        group = lsp_highlight_group,
        buffer = bufnr,
        callback = vim.lsp.buf.document_highlight,
      })
      vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        group = lsp_highlight_group,
        buffer = bufnr,
        callback = vim.lsp.buf.clear_references,
      })
      vim.api.nvim_create_autocmd("LspDetach", {
        group = lsp_attach_group,
        buffer = bufnr,
        once = true,
        callback = function()
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds({ group = lsp_highlight_group, buffer = bufnr })
        end,
      })
    end

    -- Built-in LSP completion (manual trigger via <C-Space>)
    if client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, bufnr, {
        autotrigger = false,
        convert = function(item)
          return { abbr = item.label:gsub("%b()", "") }
        end,
      })
    end

    -- Buffer-local LSP keymaps (note: Neovim 0.12 provides `grr` references, `grt` type def, `grx` codelens)
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
    end

    map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
    map("n", "gd", vim.lsp.buf.definition, "Go to definition")
    map("n", "K", vim.lsp.buf.hover, "Hover documentation")
    map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
    map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature help")
    map("n", "<leader>k", vim.lsp.buf.signature_help, "Signature help")
    map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
    map("n", "<leader>q", function()
      local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
      vim.lsp.inlay_hint.enable(not enabled, { bufnr = bufnr })
    end, "Toggle inlay hints")
  end,
})

-- Resolve gopls binary from PATH, falling back to ~/go/bin/gopls
local function resolve_gopls_cmd()
  local bin = vim.fn.exepath("gopls")
  if bin ~= "" then
    return { bin }
  end
  local gopath_bin = vim.fn.expand("~/go/bin/gopls")
  if vim.fn.executable(gopath_bin) == 1 then
    return { gopath_bin }
  end
  return { "gopls" }
end

-- Configure and enable gopls via Neovim's native LSP config (merges with pack nvim-lspconfig/lsp/gopls.lua)
vim.lsp.config("gopls", {
  cmd = resolve_gopls_cmd(),
  settings = {
    gopls = {
      gofumpt = true,
      staticcheck = true,
      usePlaceholders = true,
      completeUnimported = true,
      deepCompletion = true,
      matcher = "Fuzzy",
      diagnosticsDelay = "250ms",
      directoryFilters = { "-.git", "-.vscode", "-.idea", "-.vscode-test", "-node_modules" },
      analyses = {
        nilness = true,
        shadow = true,
        unreachable = true,
        unusedparams = true,
        unusedwrite = true,
        useany = true,
      },
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        compositeLiteralTypes = true,
        constantValues = true,
        functionTypeParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
    },
  },
})

vim.lsp.enable("gopls")
