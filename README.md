# .config

Personal configuration files for macOS.

## Setup

Clone the repository:

```sh
git clone https://github.com/Ian-Cardona/.config.git ~/Developer/config
```

Each tool has its own folder. Symlink the ones you want into `~/.config`:

```sh
mkdir -p ~/.config
ln -s ~/Developer/config/<tool> ~/.config/<tool>
```

tmux and zsh are the exceptions. Their configs link to the home folder:

```sh
ln -s ~/Developer/config/tmux/tmux.conf ~/.tmux.conf
ln -s ~/Developer/config/zsh/.zshrc ~/.zshrc
```

If the target already exists, move it out of the way first.

## Secrets

Do not commit tokens, keys, or credentials.
