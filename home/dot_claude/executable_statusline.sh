#!/usr/bin/env bash
# Status line Claude Code : dossier, branche git, modèle, % de contexte,
# limites d'abonnement (fenêtre 5 h avec heure de reset, fenêtre 7 j).
# Dépendances : jq, git. Fonctionne sous Linux (GNU date) et macOS (BSD date).
set -uo pipefail

input=$(cat)
field() { jq -r "$1 // empty" <<<"$input"; }

cwd=$(field '.workspace.current_dir // .cwd')
model=$(field '.model.display_name')
ctx=$(field '.context_window.used_percentage')
five=$(field '.rate_limits.five_hour.used_percentage')
five_reset=$(field '.rate_limits.five_hour.resets_at')
week=$(field '.rate_limits.seven_day.used_percentage')

DIM=$'\033[2m' CYAN=$'\033[36m' GREEN=$'\033[32m' YEL=$'\033[33m' RST=$'\033[0m'
sep="${DIM} | ${RST}"
out=""
add() { out="${out:+$out$sep}$1"; }

hhmm() { date -d "@$1" +%H:%M 2>/dev/null || date -r "$1" +%H:%M 2>/dev/null; }

if [[ -n $cwd ]]; then
  [[ $cwd == "$HOME" ]] && name="~" || name=${cwd##*/}
  add "${CYAN}${name}${RST}"
  branch=$(git -C "$cwd" --no-optional-locks symbolic-ref --short -q HEAD 2>/dev/null \
    || git -C "$cwd" --no-optional-locks rev-parse --short HEAD 2>/dev/null)
  [[ -n $branch ]] && add "${GREEN}${branch}${RST}"
fi
[[ -n $model ]] && add "${DIM}${model}${RST}"
[[ -n $ctx ]] && add "${DIM}ctx ${RST}$(printf '%.0f' "$ctx")%"

rl=""
if [[ -n $five ]]; then
  rl="5h $(printf '%.0f' "$five")%"
  if [[ -n $five_reset ]] && reset=$(hhmm "$five_reset") && [[ -n $reset ]]; then
    rl="$rl (resets $reset)"
  fi
fi
[[ -n $week ]] && rl="${rl:+$rl  }7d $(printf '%.0f' "$week")%"
[[ -n $rl ]] && add "${YEL}${rl}${RST}"

printf '%s' "$out"
