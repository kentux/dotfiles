# Variables d'environnement.

# home-manager (sans programs.zsh) expose ses home.sessionVariables ici.
for _p in $DOT_PREFIXES; do
  [[ -r $_p/etc/profile.d/hm-session-vars.sh ]] && { source $_p/etc/profile.d/hm-session-vars.sh; break; }
done
unset _p

typeset -U path
path=(~/.local/bin $path)

export EDITOR=${EDITOR:-nvim}
export VISUAL=$EDITOR
export PAGER=${PAGER:-less}
export LESS='-R -F -i -M'

# Pages de man en couleur (remplace le plugin colored-man-pages).
export MANPAGER="less -R --use-color -Dd+r -Du+b"
export MANROFFOPT="-P -c"
