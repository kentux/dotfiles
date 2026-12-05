# Intégrations des outils (chacune n'est activée que si l'outil est présent).

dot_has starship && eval "$(starship init zsh)"
dot_has direnv   && eval "$(direnv hook zsh)"
dot_has zoxide   && eval "$(zoxide init zsh --cmd cd)"

# fzf avant atuin : atuin reprend Ctrl-R, fzf garde Ctrl-T / Alt-C.
dot_has fzf && source <(fzf --zsh)
[[ $options[zle] == on ]] && dot_has atuin && eval "$(atuin init zsh)"

if [[ -r $GHOSTTY_RESOURCES_DIR/shell-integration/zsh/ghostty-integration ]]; then
  source $GHOSTTY_RESOURCES_DIR/shell-integration/zsh/ghostty-integration
fi
