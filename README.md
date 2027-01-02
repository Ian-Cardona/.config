# .config

My macOS dotfiles: Ghostty, tmux, zsh, Starship, Neovim, btop.

## Install

```sh
git clone https://github.com/Ian-Cardona/.config.git ~/Developer/config
cd ~/Developer/config
brew bundle
git config core.hooksPath .githooks

mkdir -p ~/.config ~/.claude/hooks
ln -s $PWD/ghostty ~/.config/ghostty
ln -s $PWD/nvim ~/.config/nvim
ln -s $PWD/btop ~/.config/btop
ln -s $PWD/starship/starship.toml ~/.config/starship.toml
ln -s $PWD/tmux/tmux.conf ~/.tmux.conf
ln -s $PWD/zsh/.zshrc ~/.zshrc
ln -s $PWD/claude/tmux-tab-color.sh ~/.claude/hooks/tmux-tab-color.sh
```

Move any existing configs first.

## Notes

- tmux prefix is `Ctrl+Space`. Turn off the macOS input source shortcut or it won't work.
- Claude Code colours its tmux tab. Needs the hooks from `claude/hooks.json` in `~/.claude/settings.json`.
- Private shell stuff goes in `~/.zshrc.local`, not here.
- The pre-commit hook blocks secrets and broken zsh files.
