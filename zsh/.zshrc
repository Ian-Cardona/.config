# --- tools ---
export EDITOR="nvim"
export NVM_DIR="$HOME/.nvm"
export KENSHI_PATH="$HOME/games/kenshi"
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"

# --- history ---
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE

# --- keys: set explicitly, or zsh switches to vi mode when EDITOR contains "vi" ---
bindkey -e

# --- tab completion ---
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'  # ignore case
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

# --- fzf: Ctrl+R searches history, Ctrl+T finds files ---
export FZF_CTRL_T_COMMAND="fd --type f --hidden --exclude .git"  # skips files git ignores
command -v fzf >/dev/null && source <(fzf --zsh)

# --- aliases: in aliases.zsh, next to this file ---
[ -r "${${(%):-%x}:A:h}/aliases.zsh" ] && source "${${(%):-%x}:A:h}/aliases.zsh"

# --- private settings for this Mac only; never in the repo ---
[ -r "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

# --- prompt ---
command -v starship >/dev/null && eval "$(starship init zsh)"

# --- grey suggestions from history, right arrow accepts ---
[ -r /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ] && source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# --- colour commands as you type: green exists, red doesn't; must stay last ---
[ -r /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
