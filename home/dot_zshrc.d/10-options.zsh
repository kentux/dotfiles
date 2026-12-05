# Options du shell, historique, complétion.

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt EXTENDED_HISTORY HIST_FCNTL_LOCK HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY

setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS PUSHD_SILENT
setopt INTERACTIVE_COMMENTS NO_BEEP
setopt EXTENDED_GLOB

bindkey -e
WORDCHARS=${WORDCHARS//[\/.-]}

# Complétions fournies par les paquets (Nix, Homebrew…).
typeset -U fpath
for _p in $DOT_PREFIXES; do
  fpath+=($_p/share/zsh/site-functions(N-/) $_p/share/zsh/vendor-completions(N-/))
done
unset _p
fpath=(~/.zfunc(N-/) $fpath)

# compinit avec cache : vérification complète au plus une fois par jour.
autoload -Uz compinit
_zcd=${XDG_CACHE_HOME:-~/.cache}/zsh/zcompdump-$ZSH_VERSION
mkdir -p ${_zcd:h}
if [[ -n $_zcd(#qN.mh+24) || ! -e $_zcd ]]; then
  compinit -d $_zcd
else
  compinit -C -d $_zcd
fi
unset _zcd

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ${XDG_CACHE_HOME:-~/.cache}/zsh/compcache

# Historique filtré par préfixe avec flèches haut/bas.
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# Échap Échap : préfixe la ligne (ou la précédente) avec sudo — remplace le plugin oh-my-zsh.
_dot_sudo() {
  [[ -z $BUFFER ]] && LBUFFER="$(fc -ln -1)"
  if [[ $BUFFER == sudo\ * ]]; then
    LBUFFER=${LBUFFER#sudo }
  else
    LBUFFER="sudo $LBUFFER"
  fi
}
zle -N _dot_sudo
bindkey '\e\e' _dot_sudo
