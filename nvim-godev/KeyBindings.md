# Neovim Keybindings

- **Leader key:** `<Space>` (`mapleader` and `maplocalleader`)
- **Modes:** `n` = Normal, `i` = Insert, `v` = Visual, `t` = Terminal

---

## File Explorer (CHADtree)

| Keybinding | Mode | Description | Source |
| :--- | :---: | :--- | :--- |
| `<leader>e` | `n` | Toggle CHADtree file explorer window | `lua/core/keymaps.lua` |
| `<leader>E` | `n` | Open CHADtree window and focus it | `lua/core/keymaps.lua` |
| `<leader>h` | `n` | Toggle CHADtree keybind help window | `lua/core/keymaps.lua` |

---

## Fuzzy Finder (Telescope)

| Keybinding | Mode | Description | Source |
| :--- | :---: | :--- | :--- |
| `<leader>f` | `n` | Find files in the workspace (`Telescope find_files`) | `lua/core/keymaps.lua` |
| `<leader>g` | `n` | Live grep text across the workspace (`Telescope live_grep`) | `lua/core/keymaps.lua` |
| `<leader>b` | `n` | List and switch between open buffers (`Telescope buffers`) | `lua/core/keymaps.lua` |
| `<leader>c` | `n` | Search and run Neovim commands (`Telescope commands`) | `lua/core/keymaps.lua` |

---

## Window & Buffer Navigation

| Keybinding | Mode | Description | Source |
| :--- | :---: | :--- | :--- |
| `<C-h>` | `n` | Move focus to the left split window | `lua/core/keymaps.lua` |
| `<C-j>` | `n` | Move focus to the lower split window | `lua/core/keymaps.lua` |
| `<C-k>` | `n` | Move focus to the upper split window | `lua/core/keymaps.lua` |
| `<C-l>` | `n` | Move focus to the right split window | `lua/core/keymaps.lua` |
| `[b` | `n` | Switch to the previous buffer (`:bprevious`) | `lua/core/keymaps.lua` |
| `]b` | `n` | Switch to the next buffer (`:bnext`) | `lua/core/keymaps.lua` |

---

## Search, Scrolling & Terminal

| Keybinding | Mode | Description | Source |
| :--- | :---: | :--- | :--- |
| `n` | `n` | Jump to next search match, center cursor, and open fold if needed (`nzzzv`) | `lua/core/keymaps.lua` |
| `N` | `n` | Jump to previous search match, center cursor, and open fold if needed (`Nzzzv`) | `lua/core/keymaps.lua` |
| `<C-d>` | `n` | Scroll half-page down and center cursor (`<C-d>zz`) | `lua/core/keymaps.lua` |
| `<C-u>` | `n` | Scroll half-page up and center cursor (`<C-u>zz`) | `lua/core/keymaps.lua` |
| `<leader>H` | `n` | Clear active search highlighting (`:nohlsearch`) | `lua/core/keymaps.lua` |
| `<Esc>` | `t` | Exit Terminal mode back to Normal mode (`<C-\><C-n>`) | `lua/core/keymaps.lua` |

---

## Visual-Mode Code Editing

| Keybinding | Mode | Description | Source |
| :--- | :---: | :--- | :--- |
| `<` | `v` | Indent selection left and preserve visual selection (`<gv`) | `lua/core/keymaps.lua` |
| `>` | `v` | Indent selection right and preserve visual selection (`>gv`) | `lua/core/keymaps.lua` |
| `J` | `v` | Move selected lines down one line and re-indent | `lua/core/keymaps.lua` |
| `K` | `v` | Move selected lines up one line and re-indent | `lua/core/keymaps.lua` |

---

## Diagnostics

| Keybinding | Mode | Description | Source |
| :--- | :---: | :--- | :--- |
| `[d` | `n` | Jump to the previous diagnostic and show its floating message | `lua/core/keymaps.lua` |
| `]d` | `n` | Jump to the next diagnostic and show its floating message | `lua/core/keymaps.lua` |
| `<leader>d` | `n` | Open floating diagnostic window for the current line | `lua/core/keymaps.lua` |
| `<leader>D` | `n` | Populate the location list with all buffer diagnostics | `lua/core/keymaps.lua` |

---

## LSP & Code Intelligence

Buffer-local mappings active whenever an LSP server (such as `gopls`) attaches to a buffer:

| Keybinding | Mode | Description | Source |
| :--- | :---: | :--- | :--- |
| `<C-Space>` | `i` | Trigger built-in LSP autocompletion menu | `lua/core/keymaps.lua` |
| `gd` | `n` | Go to symbol definition | `lua/core/lsp.lua` |
| `gD` | `n` | Go to symbol declaration | `lua/core/lsp.lua` |
| `gi` | `n` | Go to interface/symbol implementation | `lua/core/lsp.lua` |
| `K` | `n` | Show hover documentation for symbol under cursor | `lua/core/lsp.lua` |
| `<C-k>` | `i` | Show function signature help while typing arguments | `lua/core/lsp.lua` |
| `<leader>k` | `n` | Show function signature help | `lua/core/lsp.lua` |
| `<leader>rn` | `n` | Rename symbol across the project | `lua/core/lsp.lua` |
| `<leader>ca` | `n`, `v` | Open LSP code actions (supports visual range refactors like Extract Function) | `lua/core/lsp.lua` |
| `<leader>q` | `n` | Toggle LSP inlay hints for the current buffer | `lua/core/lsp.lua` |

### Neovim 0.12 Built-in LSP Defaults (Active)

| Keybinding | Mode | Description |
| :--- | :---: | :--- |
| `grr` | `n` | List all symbol references |
| `grt` | `n` | Go to type definition |
| `gri` | `n` | Go to implementation |
| `gra` | `n`, `v` | Open code actions |
| `grn` | `n` | Rename symbol |
| `grx` | `n` | Run codelens |

---

## Treesitter Selection & Code Folding

| Keybinding | Mode | Description | Source |
| :--- | :---: | :--- | :--- |
| `<C-Space>` | `n` | Start incremental syntax-node selection | `lua/core/treesitter.lua` |
| `<C-Space>` | `v` | Expand visual selection to the enclosing syntax node | `lua/core/treesitter.lua` |
| `<BS>` | `v` | Shrink visual selection to the previous syntax node | `lua/core/treesitter.lua` |
| `za` | `n` | Toggle Treesitter code fold under cursor (standard Vim) | `lua/core/options.lua` |
| `zc` / `zo` | `n` | Close / open Treesitter fold under cursor (standard Vim) | `lua/core/options.lua` |
| `zM` / `zR` | `n` | Close all / open all folds in the buffer (standard Vim) | `lua/core/options.lua` |
