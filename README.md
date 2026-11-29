# 💤 LazyVim (personal config)

Personal Neovim configuration built on the [LazyVim](https://github.com/LazyVim/LazyVim) starter.
See [AGENTS.md](AGENTS.md) for agent guidance and maintenance rules.

## Customizations

- **Colorscheme:** [Everforest](https://github.com/neanias/everforest-nvim) with the dark/hard palette in `lua/plugins/colorscheme.lua`, replacing LazyVim's default Tokyo Night.
- **Markdown:** LazyVim's `lazyvim.plugins.extras.lang.markdown` extra in `lua/plugins/markdown.lua` — in-buffer rendering, browser preview, marksman, markdownlint, and `markdown-toc`.
- **OpenCode:** `sudo-tee/opencode.nvim` in `lua/plugins/opencode.lua`, loaded at startup with wrapped prompt input and default `<leader>o` mappings.
- **Snacks:** `folke/snacks.nvim` in `lua/plugins/snacks.lua`, with the file explorer configured to show hidden files.
- **tmux navigation:** `christoomey/vim-tmux-navigator` in `lua/plugins/tmux-navigator.lua`. `<C-h>`, `<C-j>`, `<C-k>`, `<C-l>`, and `<C-\>` move across Neovim splits and tmux panes. The tmux config itself lives in `~/.tmux.conf`, outside this repository.
- **Options:** `vim.opt.autoread = true` in `lua/config/options.lua` so files changed in another pane or by git are reloaded automatically.

## Two copies of this config

This repository is git-tracked, but Neovim loads `~/.config/nvim`, which is a separate copy rather than a symlink.
Make changes here first, then copy the changed files to `~/.config/nvim` to activate them.

## Maintenance

Run from the repository root:

```bash
nvim --headless "+Lazy! install" +qa                 # install missing plugins
nvim --headless "+lua vim.wait(800)" +qa             # check startup
stylua --check .                                     # format check (if StyLua is installed)
```

Do not run `Lazy! sync` or `Lazy! update` unless explicitly requested; they change plugin versions and the lockfile.
