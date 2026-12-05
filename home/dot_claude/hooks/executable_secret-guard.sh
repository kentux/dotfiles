#!/usr/bin/env bash
# Hook UserPromptSubmit : bloque un prompt qui contient un secret avant qu'il
# parte vers le modèle. Menace visée : le collage accidentel.
# Exit 2 = prompt bloqué et effacé, stderr affiché à l'utilisateur.
# Échoue ouvert (avec avertissement) si jq manque, pour ne pas bloquer tout prompt.
command -v jq >/dev/null || { echo '{"systemMessage":"secret-guard: jq absent, garde désactivée"}'; exit 0; }

# Préfixes connus suivis d'un corps de clé (évite les faux positifs sur la prose).
patterns=(
  'AKIA[0-9A-Z]{16}'                          # AWS access key
  'gh[pousr]_[A-Za-z0-9]{36,}'                # GitHub tokens
  'github_pat_[A-Za-z0-9_]{50,}'              # GitHub fine-grained PAT
  'glpat-[A-Za-z0-9_-]{20,}'                  # GitLab PAT
  'sk-ant-[A-Za-z0-9_-]{20,}'                 # Anthropic
  'sk-(proj-)?[A-Za-z0-9_-]{32,}'             # OpenAI
  'xox[abpr]-[A-Za-z0-9-]{10,}'               # Slack
  'eyJ[A-Za-z0-9_-]{10,}\.eyJ[A-Za-z0-9_-]{10,}\.'  # JWT
  '-----BEGIN [A-Z ]*PRIVATE KEY-----'        # clé privée PEM / OpenSSH
  'AGE-SECRET-KEY-1[0-9A-Z]{50,}'             # clé age
)
regex=$(IFS='|'; echo "${patterns[*]}")

if jq -e --arg re "$regex" '.prompt | strings | test($re)' >/dev/null 2>&1; then
  echo "Prompt bloqué : il semble contenir un secret (token, clé privée, JWT…)." \
       "Référence-le par son nom (Keychain, sops, pass) au lieu de le coller." \
       "S'il était actif, considère-le comme exposé et fais-le tourner." >&2
  exit 2
fi
exit 0
