# Dotfiles

A living Ghostty, Tmux, Zsh, and Neovim setup for macOS and Linux.

This is a daily driver, not a frozen rice. Configs move as the workflow does: prompt, palette, status bar, editor, and the glue between them. The screenshots below are a snapshot of how it looks and feels right now. Expect them to lag the files. That is the point.

This repo does not install software. Clone it, symlink it, and bring your own tools.

## Color palette semantics

One palette across Ghostty, Tmux, and Neovim. Syntax colors are there to separate meaning, not to decorate.

![Color palette semantics](https://github.com/user-attachments/assets/77636367-7641-473b-a834-9b9b41578dfe)

## Transient prompts

After a command runs, the prompt collapses. History is easier to copy, and the screen stays short.

![Transient prompts](https://github.com/user-attachments/assets/5114edbb-d210-4998-b4e1-8ef817f41c49)

## Command execution time and git status tracking

The prompt reports git state and how long the last command took, in milliseconds.

![Command execution time and git status tracking](https://github.com/user-attachments/assets/b240c2db-4b28-45cb-8e20-7c1b631765b7)

## Zoxide and tab title

`cd` is zoxide, so jumps across distant directories stay short. The Ghostty / Tmux tab title follows the working directory of the pane that has focus.

![Zoxide and tab title](https://github.com/user-attachments/assets/b76eebdf-6029-444d-ac35-0f2e795070f2)

## Zsh vi mode

Vim motions on the command line. `Esc` or `jk` enters command mode. Insert / normal / visual show up as a mode badge on the prompt.

![Zsh vi mode](https://github.com/user-attachments/assets/4609b272-2a90-47d6-b855-de8eeb5f711a)

**Shell extras**

| Command | What it does |
| --- | --- |
| `ghosttyconfig` | Open the Ghostty config in Neovim |
| `darkacademia` | Play a dark-academia playlist in mpv (audio only) |
| `nf` | Fuzzy-find files and open the selection in Neovim |
| `y` | Open yazi, then `cd` into the last directory you left it in |
| `cld` | Page the newest file in `~/Downloads` with bat |
| `ls` | eza: git status, icons, sizes, directories first |
| `cat` | bat |
| `cd` | zoxide |
| `python` | `python3` |

`less` is numbered, no-wrap, with horizontal scroll. `more` is the same thing.

## Resource monitoring

Tmux keeps RAM, swap, per-core CPU, and load in the status bar. Badge backgrounds darken as the machine is pushed harder.

![Resource monitoring](https://github.com/user-attachments/assets/51616a18-02d9-4f25-9a14-0ad14b801e5e)

Splits are `|` and `-`. Resize with hjkl. Pane movement is vim-aware. Resurrect / continuum restore sessions. Graphics passthrough is on so image.nvim works inside Tmux.

## Relative line numbering, 80th column, auto `zz`

Relative numbers for motions. A column at 80 to discourage wrap and long lines. `Ctrl-d` / `Ctrl-u` (and the other jumps) end with `zz` so the cursor stays centered.

![Relative line numbering, 80th vertical column, auto zz](https://github.com/user-attachments/assets/f966ce7b-ca4a-42c9-86a1-821b80034697)

## flash.nvim

Jump by character. `s`, type the target, type the label. Built for keeping momentum.

![flash.nvim](https://github.com/user-attachments/assets/8ff29e72-b992-4145-b64f-9019d1096cd7)

## Quarto-centric

`.qmd` files with syntax highlighting for inline and fenced code (Python, R, Julia, JS, and the rest of the stack). Websites, blogs, books, and analyses stay in the terminal: Neovim + Quarto, without a heavy IDE.

![Quarto-centric](https://github.com/user-attachments/assets/dc1df5c0-798e-4a60-a382-92e25e4771a2)

lazy.nvim bootstraps on first launch. Oil, Telescope, lazygit, Mason, LSP, DAP, Molten for notebooks, VimTeX with zathura. Deletes (`d` / `c` / `x`) stay off the clipboard. nvim-treesitter tracks `main`, which needs Neovim 0.12+.

## BioSyntax, regional composition

[bioSyntax](https://biosyntax.org) is installed and ported from Vim. Sequence, variant, and alignment formats are highlighted in the pager and in Neovim — useful for inspecting regional composition, among other things.

![BioSyntax regional composition](https://github.com/user-attachments/assets/20adffb4-50ac-4a8d-9979-fe5c295c57a4)

```bash
samtools view -h aligned_hits.bam | sam-less
```

| Alias | Format |
| --- | --- |
| `sam-less` / `bam-less` | SAM / BAM |
| `vcf-less` | VCF |
| `fa-less` / `fq-less` | FASTA / FASTQ |
| `gtf-less` | GTF |
| `bed-less` | BED |
| `pdb-less` | PDB |
| `clustal-less` | Clustal |
| `fai-less` | FASTA index |
| `flagstat-less` | samtools flagstat |

No enable-file. Install [source-highlight](https://www.gnu.org/software/src-highlite/) and the bioSyntax language files. Neovim also loads `bioSyntax-vim` and `bioinformatics.nvim`. Snakemake (`Snakefile`, `*.smk`) and Quarto (`*.qmd`) are recognized as filetypes.

## AI agents, Vim motions

An agent lives in the pane next to the buffer. `Ctrl-h` / `j` / `k` / `l` moves between them. Watch it think without leaving the editor. Claude Code, Codex, Antigravity, Grok Build, and similar harnesses speak Vim motions, so the switch from Neovim does not reset your hands.

![AI agents, Vim motions](https://github.com/user-attachments/assets/69da8396-ff62-4cab-a59c-400ad7add604)

## Layout

```
.zshrc
.p10k.zsh
.tmux.conf
.tmux/status_monitor.sh   # Tmux status-bar resource monitor
.config/nvim/             # Neovim (lazy.nvim)
.config/ghostty/          # palette, Monaspace, shader
install.sh                # symlinks only
LICENSE
```

## Install

```bash
git clone https://github.com/ammaraldawood/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

`install.sh` is Zsh. It links these files into `$HOME` and `${XDG_CONFIG_HOME:-$HOME/.config}`. On macOS it also links Ghostty into `~/Library/Application Support/com.mitchellh.ghostty`. Existing real files are moved to `*.bak`. Windows is not supported.

## What you install

Whatever the configs call, for example:

- Ghostty, Neovim 0.12+, Tmux, Zsh
- Oh-My-Zsh!, Powerlevel10k, zsh-autosuggestions, zsh-syntax-highlighting (Homebrew or your distro / oh-my-zsh custom paths — `.zshrc` looks in both)
- Monaspace Variable and a Nerd Font (Meslo LG is what the prompt expects)
- eza, bat, fzf, zoxide, yazi, ripgrep, fd, lazygit, btop, mpv, yt-dlp
- `tree-sitter-cli` (nvim-treesitter `main` uses it to build parsers)
- ImageMagick (Molten / image.nvim)
- source-highlight + bioSyntax language files (for the `*-less` aliases)
- Linux clipboard for Neovim: `wl-clipboard` (Wayland) or `xclip` / `xsel` (X11)

Tmux plugins (TPM, vim-tmux-navigator, resurrect, continuum) are declared in `.tmux.conf`. Clone TPM to `~/.tmux/plugins/tpm`, then prefix + `I`. `install.sh` links `status_monitor.sh` to `~/.tmux/status_monitor.sh`.

Mason auto-installs `stylua`, `flake8`, and `shellcheck`. Language servers listed in `lspconfig.lua` (`lua_ls`, plus a few web ones) are enabled there — install the binaries yourself (Mason UI is fine).

For Molten / image.nvim: `pip install pynvim jupyter_client ipykernel`.

Skip `p10k configure` unless you want a different prompt — `.p10k.zsh` is already here.

The setup will keep changing. If a screenshot and a file disagree, the file is the source of truth.
