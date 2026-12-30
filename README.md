# .config

Personal configuration files for macOS.

## Setup

Clone the repository:

```sh
git clone https://github.com/Ian-Cardona/.config.git ~/Developer/config
```

Install the apps and tools with [Homebrew](https://brew.sh):

```sh
brew bundle --file ~/Developer/config/Brewfile
```

Each tool has its own folder. Symlink the ones you want into `~/.config`:

```sh
mkdir -p ~/.config
ln -s ~/Developer/config/<tool> ~/.config/<tool>
```

tmux, zsh and Starship are the exceptions. They link a single file:

```sh
ln -s ~/Developer/config/tmux/tmux.conf ~/.tmux.conf
ln -s ~/Developer/config/zsh/.zshrc ~/.zshrc
ln -s ~/Developer/config/starship/starship.toml ~/.config/starship.toml
```

If the target already exists, move it out of the way first.

### Claude tab colours

Colours the tmux tab that Claude Code runs in: yellow working, green done, red needs you.

```sh
mkdir -p ~/.claude/hooks
ln -s ~/Developer/config/claude/tmux-tab-color.sh ~/.claude/hooks/tmux-tab-color.sh
```

Then copy the `hooks` block from `claude/hooks.json` into `~/.claude/settings.json`.

## Secrets

Do not commit tokens, keys, or credentials.
Private settings go in `~/.zshrc.local`, which is outside this repo.

A check runs before each commit and blocks likely secrets and broken zsh files.
Turn it on once after cloning:

```sh
git config core.hooksPath .githooks
```
