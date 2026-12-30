# --- listing files ---
alias ls="ls -G"             # colours
alias la="ls -A"             # include hidden files
alias ll="ls -lh"            # details, readable sizes
alias lla="ls -lAh"          # details, include hidden files

# --- getting around ---
alias ..="cd .."
alias ...="cd ../.."
alias dev="cd ~/Developer"
alias cfg="cd ~/Developer/config"

# --- homebrew ---
alias bi="brew install"
alias brm="brew uninstall"
alias bs="brew search"
alias bl="brew leaves"       # tools you installed yourself
alias bup="brew update && brew upgrade"
alias bclean="brew autoremove && brew cleanup"

# --- git ---
alias gs="git status -sb"
alias gp="git push"
alias gl="git pull"
alias gb="git branch"
alias gsw="git switch"
alias glog="git log --oneline --graph --decorate -15"

# --- apps ---
alias v="nvim"
alias lg="lazygit"
