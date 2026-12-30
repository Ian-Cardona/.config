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

tmux is the exception. Its config links to the home folder:

```sh
ln -s ~/Developer/config/tmux/tmux.conf ~/.tmux.conf
```

If the target already exists, move it out of the way first.

## Secrets

Do not commit tokens, keys, or credentials.
