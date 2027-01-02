# .config

My macOS config files.

| Folder | What | Lives at |
|---|---|---|
| `ghostty` | terminal | `~/.config/ghostty` |
| `tmux` | prefix is `Ctrl+Space` | `~/.tmux.conf` |
| `zsh` | shell and aliases | `~/.zshrc` |
| `starship` | prompt | `~/.config/starship.toml` |
| `nvim` | editor, set up for Go | `~/.config/nvim` |
| `btop` | system monitor | `~/.config/btop` |
| `claude` | colours the tmux tab by Claude Code status | `~/.claude/hooks` |

Everything is symlinked from here. `Brewfile` lists my apps and tools.

## tmux keys

After the prefix:

| Key | Opens |
|---|---|
| `g` | lazygit |
| `G` | the repo on GitHub |
| `y` | yazi |
| `b` | btop |
| `r` | reloads the config |

## New Mac

1. Install [Homebrew](https://brew.sh).

2. Clone this and install everything:

   ```sh
   git clone https://github.com/Ian-Cardona/.config.git ~/Developer/config
   cd ~/Developer/config
   brew bundle
   git config core.hooksPath .githooks
   ```

   The last line turns on the check that stops me committing secrets.

3. Link the configs. Move any existing ones first.

   ```sh
   mkdir -p ~/.config ~/.claude/hooks
   ln -s $PWD/ghostty ~/.config/ghostty
   ln -s $PWD/nvim ~/.config/nvim
   ln -s $PWD/btop ~/.config/btop
   ln -s $PWD/starship/starship.toml ~/.config/starship.toml
   ln -s $PWD/tmux/tmux.conf ~/.tmux.conf
   ln -s $PWD/zsh/.zshrc ~/.zshrc
   ln -s $PWD/claude/tmux-tab-color.sh ~/.claude/hooks/tmux-tab-color.sh
   ```

4. Turn off the input source shortcuts in System Settings > Keyboard > Keyboard Shortcuts, or `Ctrl+Space` won't reach tmux.

5. Install [Claude Code](https://claude.com/claude-code), which isn't in the Brewfile. Then copy the hooks from `claude/hooks.json` into `~/.claude/settings.json`.

6. Put private shell settings in `~/.zshrc.local`. That file isn't in this repo, so copy it from the old Mac.
