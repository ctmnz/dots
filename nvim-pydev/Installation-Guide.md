# Installation Guide

Cross-platform setup instructions for this Neovim 0.12 Python IDE configuration on **macOS**, **Linux**, and **Windows (WSL2)**.

Once prerequisites are installed, installation on every OS is simply cloning your repo and creating a symlink with `ln -s`.

---

## Core Requirements (All Platforms)

| Tool | Required For |
| --- | --- |
| **Neovim >= 0.12** | Native `vim.pack`, `vim.o.autocomplete`, `vim.lsp.config` |
| **Git, `curl`, `unzip`, `tar`** | `vim.pack` and Mason package installs |
| **C compiler (`gcc` / `clang`) + `tree-sitter-cli`** | Compiling `nvim-treesitter` (`main` branch) parsers |
| **Python 3** (+ `venv` module on Debian/Ubuntu) | `basedpyright`, `ruff`, `CHADtree`, `iron.nvim`, `neotest` |
| **`uv`** *(recommended)* | Zero-config `debugpy` debugging (`nvim-dap-python`) and Python project envs |
| **`fzf`, `ripgrep` (`rg`), `fd`** | `fzf-lua`, `grug-far.nvim`, `venv-selector.nvim` |
| **A Nerd Font** | Diagnostic icons, `nvim-web-devicons`, `lualine` |

---

## 1. Install Prerequisites by OS

### macOS

1. Install Xcode Command Line Tools (C compiler & git):
   ```bash
   xcode-select --install
   ```
2. Install Neovim and CLI tools with [Homebrew](https://brew.sh):
   ```bash
   brew install neovim git ripgrep fd fzf tree-sitter-cli python uv
   ```
3. *(Optional)* Install a Nerd Font and select it in your terminal settings:
   ```bash
   brew install --cask font-jetbrains-mono-nerd-font
   ```
   *(Clipboard works natively via macOS `pbcopy`/`pbpaste`.)*

---

### Linux

> **Important:** Most distro repositories (especially Ubuntu/Debian LTS) ship older Neovim versions (< 0.12). Install Neovim >= 0.12 from the official release tarball (shown below) unless your distro already ships 0.12+ (e.g., Arch).

#### Ubuntu / Debian

1. Install system tools, Python venv, and clipboard support:
   ```bash
   sudo apt update
   sudo apt install -y git curl unzip tar build-essential python3 python3-venv python3-pip \
     ripgrep fd-find fzf
   ```
   Install clipboard provider for your display server:
   ```bash
   # Wayland
   sudo apt install -y wl-clipboard
   # X11
   sudo apt install -y xclip
   ```
2. Symlink `fdfind` to `fd` (Ubuntu/Debian installs `fd-find` as `fdfind`):
   ```bash
   mkdir -p ~/.local/bin
   ln -sf "$(which fdfind)" ~/.local/bin/fd
   ```
   Make sure `~/.local/bin` is in your `$PATH` (add `export PATH="$HOME/.local/bin:$PATH"` to `~/.bashrc` or `~/.zshrc`).
3. Install **Neovim >= 0.12** (official prebuilt tarball, x86_64):
   ```bash
   curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
   sudo rm -rf /opt/nvim-linux-x86_64
   sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
   rm nvim-linux-x86_64.tar.gz
   sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
   ```
   *(On ARM64 Linux, replace `x86_64` with `arm64`.)*
4. Install **`uv`** and **`tree-sitter-cli`**:
   ```bash
   curl -LsSf https://astral.sh/uv/install.sh | sh
   ```
   For `tree-sitter-cli` (apt's version is often too old for `nvim-treesitter` `main`), install via `cargo`, `npm`, or prebuilt release binary:
   ```bash
   # Option A (if npm is installed):
   npm install -g tree-sitter-cli
   # Option B (if cargo is installed):
   cargo install --locked tree-sitter-cli
   # Option C (prebuilt binary, x86_64):
   curl -LO https://github.com/tree-sitter/tree-sitter/releases/latest/download/tree-sitter-linux-x64.gz
   gunzip tree-sitter-linux-x64.gz
   chmod +x tree-sitter-linux-x64
   mv tree-sitter-linux-x64 ~/.local/bin/tree-sitter
   ```

#### Fedora

```bash
sudo dnf install -y git curl unzip tar gcc gcc-c++ make python3 python3-pip \
  ripgrep fd-find fzf wl-clipboard xclip
curl -LsSf https://astral.sh/uv/install.sh | sh
```
Then install **Neovim >= 0.12** (if `dnf info neovim` is < 0.12) and **`tree-sitter-cli`** using steps 3–4 from Ubuntu/Debian above.

#### Arch Linux

```bash
sudo pacman -S --needed neovim git curl unzip tar base-devel python python-pip \
  ripgrep fd fzf tree-sitter-cli uv wl-clipboard xclip ttf-jetbrains-mono-nerd
```

---

### Windows (WSL2 — Linux on Windows)

1. Use **WSL2** with **Windows Terminal** (recommended for full 24-bit color and Nerd Font rendering).
2. Install a Nerd Font **on Windows** (e.g., [JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads)) and select it in **Windows Terminal → Settings → your WSL profile → Appearance → Font face**.
3. Inside your WSL Linux shell, follow the **Ubuntu / Debian** (or your WSL distro's) steps above to install Neovim >= 0.12, `ripgrep`, `fd`, `fzf`, `python3-venv`, `uv`, and `tree-sitter-cli` *(skip `wl-clipboard`/`xclip`)*.
4. **Clipboard on WSL:**
   - [init.lua](./init.lua) automatically falls back to Windows' built-in `clip.exe` and `powershell.exe`, so clipboard works out of the box.
   - *(Optional, faster)* Install `win32yank.exe` on Windows (e.g., `winget install equalsraf.win32yank` or `scoop install win32yank`) so it is reachable on your WSL `$PATH`; Neovim will automatically prefer it.
5. **Performance tip:** Always clone this repo and your Python projects inside the **WSL Linux filesystem** (`~/...`), **not** under `/mnt/c/...`. Working under `/mnt/c/...` severely slows down Neovim, Git, `ripgrep`, `fd`, and `basedpyright`.

---

## 2. Clone & Symlink (`ln -s`)

Run the same commands on **macOS**, **Linux**, and **WSL**:

```bash
# 1. Clone your config repo (replace <REPO_URL> with your git remote)
mkdir -p ~/.config/nvim-hub
git clone <REPO_URL> ~/.config/nvim-hub/nvim-pydev

# 2. Back up any existing Neovim config (important: avoids nesting the symlink inside an existing folder)
[ -e ~/.config/nvim ] && mv ~/.config/nvim ~/.config/nvim.bak

# 3. Create the symbolic link (always use full paths)
mkdir -p ~/.config
ln -s "$HOME/.config/nvim-hub/nvim-pydev" "$HOME/.config/nvim"
```

Verify the symlink:
```bash
ls -la ~/.config/nvim
```

---

## 3. First Launch Setup

1. **Start Neovim:**
   ```bash
   nvim
   ```
   On first launch:
   - `vim.pack` automatically clones all plugins listed in [init.lua](./init.lua) (pinned to [nvim-pack-lock.json](./nvim-pack-lock.json)).
   - Mason automatically installs `basedpyright`, `ruff`, and `lua_ls` in the background (check progress with `:Mason`).

2. **Install Treesitter parsers** (inside Neovim):
   ```vim
   :TSInstall python toml yaml json markdown
   ```

3. **Build CHADtree dependencies** (inside Neovim, once):
   ```vim
   :CHADdeps
   ```
   Restart Neovim after `:CHADdeps` finishes.

4. *(Optional)* **Install `debugpy` via Mason** if you do not use `uv`:
   ```vim
   :MasonInstall debugpy
   ```
   *(If `uv` is installed, `nvim-dap-python` automatically runs `debugpy` through `uv` with no extra setup.)*

5. **Verify everything:**
   ```vim
   :checkhealth vim.lsp nvim-treesitter fzf_lua
   ```

---

## 4. Syncing & Updating Across Machines

### What to track in Git
- **Commit:** `init.lua`, `nvim-pack-lock.json`, `Keymaps.md`, `Installation-Guide.md`
- **Ignore:** `nvim.log` (add to `.gitignore`)

### Pulling updates on another machine
```bash
cd ~/.config/nvim
git pull
```
Then open Neovim — `vim.pack` will sync plugins to match `nvim-pack-lock.json`.

### Updating plugins intentionally
Inside Neovim:
```lua
:lua vim.pack.update()
```
Then commit the updated `nvim-pack-lock.json` to your git repo so all machines stay on the same tested revisions.

### Cleaning unused plugins
If you remove a plugin from `init.lua`, prune inactive plugins from disk and `nvim-pack-lock.json` with:
```lua
:lua vim.pack.del(vim.tbl_map(function(p) return p.spec.name end, vim.tbl_filter(function(p) return not p.active end, vim.pack.get())))
```
