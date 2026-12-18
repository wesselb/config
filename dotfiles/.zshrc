eval "$(/opt/homebrew/bin/brew shellenv)"

HISTFILE=$HOME/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt AUTO_CD INTERACTIVE_COMMENTS
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_VERIFY
setopt SHARE_HISTORY INC_APPEND_HISTORY

# Autocompletions:
autoload -Uz compinit && compinit

# Use menu-style autocompletion and be able to cycle backwards.
zstyle ':completion:*' menu select
bindkey '^[[Z' reverse-menu-complete

# Word style `bash` only treats alphanumeric characters as words characters. 
bindkey '^[^?' backward-kill-word
autoload -U select-word-style
select-word-style bash

source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Initialise `starship`.
eval "$(starship init zsh)"

# Enable `fzf`.
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

alias gst="git status"
alias gb="git branch"
alias gco="git checkout"
alias gc="git commit -v"
alias gd="git diff"
alias gp="git push"
alias gl="git pull"

alias vim=nvim
alias rm=trash

# `uv` needs this.
export PATH="$HOME/.local/bin:$PATH"

# Note taking and searching:
export PATH="$PATH:$HOME/Dropbox/Projects/Development/Note/bin"
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
