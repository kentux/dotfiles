# Alias génériques (rien de spécifique à une machine ou un réseau ici).

if ls --color=auto -d . &>/dev/null; then
  alias ls='ls --color=auto'
else
  alias ls='ls -G'
fi
alias ll='ls -lha'
alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'

alias gs='git status'
alias gd='git diff'
alias gl='git log --oneline --graph --decorate'
alias gp='git push'
alias gpl='git pull'

dot_has nvim && alias vimdiff='nvim -d'
