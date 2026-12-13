# Neovim Keymaps

Reference for all keymaps configured in [init.lua](./init.lua) (Neovim 0.12 Python IDE setup).

**Leader keys:** `<leader>` and `<localleader>` are both mapped to `<Space>`.

**Mode legend:** `n` = Normal, `i` = Insert, `v` = Visual & Select, `x` = Visual only, `o` = Operator-pending.

---

## General & Completion

| Key | Mode | Description |
| --- | --- | --- |
| `<Esc>` | `n` | Clear search highlight (`:nohlsearch`). |
| `g?` | `n` | Open floating window with diagnostics for the current line. |
| `<Tab>` | `i` | Select next item when the completion menu is open; otherwise insert a tab/indent. |
| `<S-Tab>` | `i` | Select previous item when the completion menu is open; otherwise default `<S-Tab>`. |

> **Native completion tip:** Use `<C-y>` to confirm the selected completion item and `<C-e>` to dismiss the popup menu.

---

## LSP (Buffer-local on `LspAttach`)

Active whenever `basedpyright`, `ruff`, or `lua_ls` attaches to a buffer.

### Custom Mappings

| Key | Mode | Description |
| --- | --- | --- |
| `gd` | `n` | Go to definition. |
| `grd` | `n` | Go to definition (alias matching `gr*` convention). |
| `gD` | `n` | Go to declaration. |
| `gi` | `n` | Go to implementation. |
| `grf` | `n` | Format the current buffer asynchronously (`ruff` for Python, `lua_ls` for Lua). |
| `<C-k>` | `n` | Show signature help for the function under the cursor. |
| `<leader>rn` | `n` | Rename the symbol under the cursor across the workspace. |
| `<leader>ca` | `n`, `v` | Open available LSP code actions (quick fixes, refactors, Ruff fixes). |
| `<leader>q` | `n` | Toggle LSP inlay hints (`basedpyright` / `lua_ls`) for the current buffer. |

### Neovim 0.12 Built-in LSP Defaults

| Key | Mode | Description |
| --- | --- | --- |
| `K` | `n` | Show hover documentation (`basedpyright` for Python). |
| `grr` | `n` | List all references to the symbol under the cursor. |
| `gra` | `n`, `x` | Code action. |
| `grn` | `n` | Rename symbol. |
| `gri` | `n` | Go to implementation. |
| `grt` | `n` | Go to type definition. |
| `gO` | `n` | List document symbols. |
| `<C-s>` | `i` | Signature help while typing in Insert mode. |

---

## Fuzzy Finder (`fzf-lua`)

| Key | Mode | Description |
| --- | --- | --- |
| `<leader>ff` | `n` | Find files in the current workspace. |
| `<leader>fg` | `n` | Live grep across workspace files (`rg`). |
| `<leader>fb` | `n` | Search and switch between open buffers. |
| `<leader>fs` | `n` | Search LSP symbols in the current document. |
| `<leader>fS` | `n` | Search LSP symbols across the entire workspace. |
| `<leader>fd` | `n` | Search all workspace diagnostics. |
| `<leader>fr` | `n` | Resume the previous `fzf-lua` search. |

---

## File Explorer (`CHADtree`)

| Key | Mode | Description |
| --- | --- | --- |
| `<leader>e` | `n` | Toggle the CHADtree file explorer sidebar. |
| `<leader>E` | `n` | Open and move focus directly into the CHADtree sidebar. |

---

## Python Virtual Environment (`venv-selector.nvim`)

| Key | Mode | Description |
| --- | --- | --- |
| `<leader>v` | `n` | Open `fzf-lua` picker (`:VenvSelect`) to select a Python virtual environment and update LSP/DAP. |

---

## Python Debugging (`nvim-dap` + `nvim-dap-python`)

| Key | Mode | Description |
| --- | --- | --- |
| `<leader>db` | `n` | Toggle a breakpoint on the current line. |
| `<leader>dc` | `n` | Start a debug session or continue execution to the next breakpoint. |
| `<leader>di` | `n` | Step into the function call on the current line. |
| `<leader>do` | `n` | Step over the current line. |
| `<leader>dO` | `n` | Step out of the current function. |
| `<leader>dr` | `n` | Toggle the interactive DAP REPL window. |
| `<leader>dk` | `n` | Hover/inspect the value of the variable under the cursor. |
| `<leader>dx` | `n` | Terminate the active debug session. |

---

## Python Testing (`neotest` + `neotest-python`)

Configured with `pytest` as the test runner.

| Key | Mode | Description |
| --- | --- | --- |
| `<leader>tt` | `n` | Run the nearest test under/above the cursor. |
| `<leader>tf` | `n` | Run all tests in the current file. |
| `<leader>td` | `n` | Debug the nearest test using `nvim-dap`. |
| `<leader>to` | `n` | Open and focus the output window for the nearest test. |
| `<leader>ts` | `n` | Toggle the test summary tree sidebar. |

---

## Interactive Python REPL (`iron.nvim`)

Uses the active `$VIRTUAL_ENV/bin/python` if set, otherwise falls back to `python3`.

| Key | Mode | Description |
| --- | --- | --- |
| `<leader>ir` | `n` | Toggle the bottom Python REPL split. |
| `<leader>is` | `n` | Send a motion to the REPL (e.g., `<leader>isaf` sends a function). |
| `<leader>is` | `v` | Send the current visual selection to the REPL. |
| `<leader>il` | `n` | Send the current line to the REPL. |
| `<leader>if` | `n` | Send the entire current file to the REPL. |
| `<leader>ic` | `n` | Clear the REPL output. |
| `<leader>iq` | `n` | Quit/exit the REPL process. |
| `<leader>i<Space>` | `n` | Send interrupt (`Ctrl-C`) to the REPL. |

---

## Treesitter Textobjects & Motions (`nvim-treesitter-textobjects`)

### Textobject Selection

Combine with operators like `d`, `c`, `y`, `v`, or `<leader>is` (e.g., `daf` deletes a function, `vic` selects inside a class).

| Key | Mode | Description |
| --- | --- | --- |
| `af` / `if` | `x`, `o` | Select outer / inner function. |
| `ac` / `ic` | `x`, `o` | Select outer / inner class. |
| `aa` / `ia` | `x`, `o` | Select outer / inner argument (parameter). |

### Structural Navigation

| Key | Mode | Description |
| --- | --- | --- |
| `]f` / `[f` | `n`, `x`, `o` | Jump to next / previous function start. |
| `]F` / `[F` | `n`, `x`, `o` | Jump to next / previous function end. |
| `]c` / `[c` | `n`, `x`, `o` | Jump to next / previous class start. |
| `]C` / `[C` | `n`, `x`, `o` | Jump to next / previous class end. |

---

## Git (`gitsigns.nvim`)

Buffer-local mappings active in Git-tracked files.

| Key | Mode | Description |
| --- | --- | --- |
| `]h` / `[h` | `n` | Jump to next / previous Git diff hunk. |
| `<leader>hs` | `n`, `v` | Stage the current hunk (or selected lines). |
| `<leader>hr` | `n`, `v` | Reset/discard changes in the current hunk (or selected lines). |
| `<leader>hp` | `n` | Preview the current hunk diff in a floating window. |
| `<leader>hb` | `n` | Show Git blame information for the current line. |

---

## Project-Wide Search & Replace (`grug-far.nvim`)

| Key | Mode | Description |
| --- | --- | --- |
| `<leader>sr` | `n` | Open `grug-far` project-wide search and replace buffer. |
| `<leader>sr` | `v` | Open `grug-far` pre-filled with the current visual selection. |

---

## Folding (`nvim-origami`)

| Key | Mode | Description |
| --- | --- | --- |
| `<leader><CR>` | `n` | Toggle fold under cursor (`za`). |
| `h` / `^` | `n` | Close fold when at the left edge / indent (`nvim-origami` `foldKeymaps`). |
| `l` / `$` | `n` | Open fold when on a closed fold (`nvim-origami` `foldKeymaps`). |

---

## Editing Helpers (`mini.pairs` & `mini.surround`)

- **`mini.pairs`**: Automatically inserts and deletes matching brackets/quotes (`()`, `[]`, `{}`, `""`, `''`) in Insert mode.
- **`mini.surround`** (default mappings):

| Key | Mode | Description |
| --- | --- | --- |
| `sa{motion}{char}` | `n`, `x` | Add surrounding characters around motion/selection (e.g., `saiw"` quotes a word). |
| `sd{char}` | `n` | Delete surrounding characters (e.g., `sd'` removes surrounding single quotes). |
| `sr{old}{new}` | `n` | Replace surrounding characters (e.g., `sr"'` changes `"` to `'`). |
| `sf{char}` / `sF{char}` | `n` | Find right / left surrounding character. |
| `sh{char}` | `n` | Highlight surrounding characters. |
