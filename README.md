**If you want this daily driver,** [star the repo](https://github.com/ammaraldawood/dotfiles) to keep the Rex and Neovim setup in your list. [Fork it](https://github.com/ammaraldawood/dotfiles/fork) and change the keymap, palette, or status bar instead of copying pieces out by hand. Watch the repo if you want those later changes. The screenshots are a snapshot, and the files move.

A Quarto-centric setup with Rex (from Superlogical), Zsh, and Neovim for macOS and Linux, tailored for data scientists, machine learning scientists, statisticians, and bioinformaticians.

This is a daily driver, not a frozen rice. The screenshots below are a snapshot of how it looked at a certain point in time, so expect them to lag the files.
This repo does not install software. Clone it, symlink it, and bring your own tools.

# Features

## Rex Terminal Multiplexer

[Rex](https://superlogical.org) replaces Ghostty and Tmux with native GPU acceleration and Lua-based configuration (`~/.config/rex/init.lua`):

- **Vim-Style Pane Navigation**: `Ctrl + h/j/k/l` moves focus across adjacent panes.
- **Directional Splits**: `Ctrl + Shift + h/j/k/l` instantly creates a new pane in the specified direction.
- **Tab Management**: `Alt + t` (new tab), `Alt + n` (next tab), `Alt + p` (previous tab).
- **Zoom & Focus**: `Alt + z` toggles fullscreen zoom for the active pane.
- **Interactive Resize Mode**: `Alt + r` enters modal pane resizing (use `h/j/k/l` for 10-unit adjustments, `Esc` to exit).

## Streamlined Single-Line Prompt (.p10k.zsh)

Configured for high density without visual clutter or terminal reflow artifacts:

- **Left-Aligned Unified Status**: All essential elements (execution time, exit status, background jobs, tool/runtime environments, and git VCS status) live directly on the left.
- **No Reflow Glitches**: Right prompt elements are disabled (`POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS=()`), ensuring seamless terminal resizing in Rex.
- **Clean Single-Line Style**: Multiline prefixes and frame characters (`╭─`, `├─`, `╰─`) are removed for maximum usable vertical space.
- **Pre-Content Icons**: `POWERLEVEL9K_ICON_BEFORE_CONTENT=true` ensures clear glyph alignment across Meslo / Nerd Font symbols.

## Transient Prompts

After a command runs, the prompt collapses. History is easier to copy, and the screen stays short.

![Transient prompts](https://github.com/user-attachments/assets/5114edbb-d210-4998-b4e1-8ef817f41c49)

## Command Execution Time and Git Status Tracking

The prompt reports git state and how long the last command took, in milliseconds.

![Command execution time and git status tracking](https://github.com/user-attachments/assets/b240c2db-4b28-45cb-8e20-7c1b631765b7)

## Zoxide and Smart Directory Navigation

`cd` is zoxide, so jumps across distant directories stay short. Works smoothly across Rex tabs and panes.

## Zsh Vi Mode

Vim motions on the command line. `Esc` or `jk` enters command mode. Insert / normal / visual show up as a mode badge on the prompt.

![Zsh vi mode](https://github.com/user-attachments/assets/4609b272-2a90-47d6-b855-de8eeb5f711a)

## Color Palette Semantics

One unified dark palette across Rex and Neovim (migrated directly from Ghostty). Syntax colors are there to separate semantic meaning, not to decorate.

## Relative Line Numbering, 80th Column, Auto `zz`

Relative numbers for motions. A column at 80 to discourage wrap and long lines. `Ctrl-d` / `Ctrl-u` (and the other jumps) end with `zz` so the cursor stays centered.

![Relative line numbering, 80th vertical column, auto zz](https://github.com/user-attachments/assets/f966ce7b-ca4a-42c9-86a1-821b80034697)

## Neovim Navigation

Jump by character using flash.nvim. `s`, type the target, type the label. Built for keeping momentum.

![flash.nvim](https://github.com/user-attachments/assets/8ff29e72-b992-4145-b64f-9019d1096cd7)

## Quarto-centric Setup

`.qmd` files with syntax highlighting for inline and fenced code (Python, R, Julia, JS, and the rest of the stack). Websites, blogs, books, and analyses stay in the terminal: Neovim + Quarto, without a heavy IDE.

![Quarto-centric](https://github.com/user-attachments/assets/dc1df5c0-798e-4a60-a382-92e25e4771a2)

## AI Agents, Vim Motions

An agent lives in the pane next to the buffer. `Ctrl-h` / `j` / `k` / `l` moves seamlessly between Rex panes. Watch it think without leaving the editor. Claude Code, Codex, Antigravity, Grok Build, and similar harnesses speak Vim motions, so the switch from Neovim does not reset your hands.

![AI agents, Vim motions](https://github.com/user-attachments/assets/69da8396-ff62-4cab-a59c-400ad7add604)

## BioSyntax

[bioSyntax](https://biosyntax.org) is ported from Vim. Sequence, variant, and alignment formats are highlighted in the pager and in Neovim — useful for inspecting regional composition, among other things. You'll have to install bioSyntax manually for Vim from source, this only takes care of the Vim-to-Neovim link.

![BioSyntax regional composition](https://github.com/user-attachments/assets/20adffb4-50ac-4a8d-9979-fe5c295c57a4)

## Shell Extras

| Command | What it does |
| --- | --- |
| `darkacademia` | Play a dark-academia playlist in mpv (audio only) |
| `nf` | Fuzzy-find files and open the selection in Neovim |
| `y` | Open yazi, then `cd` into the last directory you left it in |
| `cld` | Page the newest file in `~/Downloads` with bat |
| `ls` | eza: git status, icons, sizes, directories first |
| `cat` | bat |
| `cd` | zoxide |

`less` is numbered, no-wrap, with horizontal scroll. `more` is the same thing.

Panes in Rex are split using `Ctrl+Shift+h/j/k/l`. Pane focus movement is vim-aware with `Ctrl+h/j/k/l`. In Neovim, use `Ctrl+w h/j/k/l` for internal Neovim window splits.
`~/.hushlogin` suppresses the default login banner for clean and instantaneous terminal startup.

lazy.nvim bootstraps on first launch. Oil, Telescope, lazygit, Mason, LSP, DAP, Molten for notebooks, VimTeX with zathura. Deletes (`d` / `c` / `x`) stay off the clipboard. nvim-treesitter tracks `main`, which needs Neovim 0.12+.

No enable-file. Install [source-highlight](https://www.gnu.org/software/src-highlite/) and the bioSyntax language files. Neovim also loads `bioSyntax-vim` and `bioinformatics.nvim`. Snakemake (`Snakefile`, `*.smk`) and Quarto (`*.qmd`) are recognized as filetypes.

# Install

```bash
git clone https://github.com/ammaraldawood/dotfiles.git ~/github/dotfiles
cd ~/github/dotfiles
./install.sh
```

`install.sh` is Zsh. It symlinks these files into `$HOME` and `${XDG_CONFIG_HOME:-$HOME/.config}` (`.zshrc`, `.p10k.zsh`, `.hushlogin`, `.config/nvim`, `.config/rex`). Existing real files are moved to `*.bak`. Windows is not supported.

# What you install

Whatever the configs call, for example:

- Rex (from Superlogical), Neovim 0.12+, Zsh
- Oh-My-Zsh!, Powerlevel10k, zsh-autosuggestions, zsh-syntax-highlighting (Homebrew or your distro / oh-my-zsh custom paths — `.zshrc` looks in both)
- Monaspace Variable and a Nerd Font (Meslo LG is what the prompt expects)
- eza, bat, fzf, zoxide, yazi, ripgrep, fd, lazygit, btop, mpv, yt-dlp
- `tree-sitter-cli` (nvim-treesitter `main` uses it to build parsers)
- ImageMagick (Molten / image.nvim)
- source-highlight + bioSyntax language files (for the `*-less` aliases)
- Linux clipboard for Neovim: `wl-clipboard` (Wayland) or `xclip` / `xsel` (X11)

Mason auto-installs `stylua`, `flake8`, and `shellcheck`. Language servers listed in `lspconfig.lua` (`lua_ls`, plus a few web ones) are enabled there — install the binaries yourself (Mason UI is fine).

For Molten / image.nvim: `pip install pynvim jupyter_client ipykernel`.

Skip `p10k configure` unless you want a different prompt — `.p10k.zsh` is already here.
