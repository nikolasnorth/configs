# configs

Personal dotfiles for macOS and Linux.

## What's Included

| Config | Description |
|--------|-------------|
| `zsh/.zshrc` | Zsh with fzf, eza, and zoxide |
| `nvim/init.lua` | Neovim with treesitter, completion, and fuzzy finding (needs nvim 0.12+ and `tree-sitter-cli`) |
| `git/.gitconfig` | Git settings |
| `claude/CLAUDE.md` | Claude Code instructions (Conventional Commits) |
| `t3code/themes/carbon.json` | Carbon theme for T3 Code (copy into T3 Code's `userdata/themes/`; symlinks are ignored) |

## Install

```bash
git clone https://github.com/nikolasnorth/configs.git ~/code/configs
cd ~/code/configs
brew bundle       # install command-line tools
./install.sh      # link configs
```

The setup script only backs up conflicting files and creates configuration
symlinks. Command-line tools come from the `Brewfile`, which needs
[Homebrew](https://brew.sh).

## Key Bindings

**nvim** (leader: `Space`)
- `Space ff` - find files
- `Space fg` - live grep
- `Space fb` - find buffers
- `Space fr` - recent files
- `Space gb` - git blame line
- `Space gp` - preview git changes

## Neovim Plugins

| Plugin | Purpose |
|--------|---------|
| lazy.nvim | Plugin manager |
| nvim-treesitter | Syntax highlighting |
| gitsigns.nvim | Git gutter signs, blame |
| fzf-lua | Fuzzy finder |
| which-key.nvim | Shows leader keybindings |
| nvim-autopairs | Auto-close brackets, quotes |
| lualine.nvim | Status line |
| blink.cmp | Completion |
| render-markdown.nvim | Markdown rendering |
| catppuccin | Theme |

## Theme

- Neovim: Catppuccin Mocha
