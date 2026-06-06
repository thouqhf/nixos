PROMPT="➜ [%c] "
bindkey -v '^?' backward-delete-char
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_ignore_dups
setopt hist_save_no_dups
setopt hist_find_no_dups
bindkey '^k' history-search-backward
bindkey '^j' history-search-forward
alias ls='ls --color'
