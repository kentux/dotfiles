# dotfiles

Mes dotfiles de poste, gérés avec [chezmoi](https://www.chezmoi.io/) : zsh sans framework + [starship](https://starship.rs/), atuin, zoxide, fzf, et la conf de mes agents IA (Claude Code, Copilot CLI).

Ce repo est la **couche perso**, publique et générique. Sur chaque poste, des couches privées viennent s'empiler par-dessus (voir [Couches](#couches)).

## Installation

Prérequis : `git`, `chezmoi`, `jq` ; pour le shell : `starship`, `atuin`, `zoxide`, `fzf`, `zsh-autosuggestions`, `zsh-syntax-highlighting` (via Nix, Homebrew…). Tout est optionnel : un outil absent est simplement ignoré.

```sh
git clone https://github.com/kentux/dotfiles ~/git/dotfiles
chezmoi init --source ~/git/dotfiles
chezmoi diff     # relire
chezmoi apply
```

Le repo reste dans `~/git/dotfiles` : `chezmoi init` écrit ce `sourceDir` dans `~/.config/chezmoi/chezmoi.toml`.

## Couches

Une couche = un repo + une instance chezmoi. Le wrapper `dot` (installé dans `~/.local/bin`) les applique dans l'ordre, la couche perso d'abord.

```sh
dot init <couche> <url-du-repo>   # clone dans ~/git/dotfiles-<couche>
dot                               # = dot apply, toutes les couches
dot diff | status | update        # toutes les couches
dot -l <couche> add <fichier>     # commande ciblée (perso par défaut)
dot layers
```

Les autres couches complètent celle-ci sans toucher à ses fichiers :

| Point d'extension | Usage |
|---|---|
| `~/.zshrc.d/*.zsh` | sourcés par ordre lexical ; perso `00`–`49`, autres couches `50`–`89`, `90+` en dernier |
| `~/.claude/settings.json` | fichier mutable : chaque couche y fusionne ses propres clés via un `modify_` |
| `claude mcp add` | chaque couche enregistre ses MCP par un script `run_onchange_` |

## Contenu

```
home/                         # source chezmoi (.chezmoiroot)
├── dot_zshrc                 # minimal : Homebrew, préfixes de paquets, source ~/.zshrc.d/
├── dot_zshrc.d/              # options, alias, plugins, outils, syntax-highlighting
├── dot_config/               # starship.toml, atuin/config.toml
├── dot_local/bin/dot         # wrapper des couches
├── dot_agents/AGENTS.md      # instructions globales de tous les agents
├── dot_claude/               # CLAUDE.md (@import d'AGENTS.md), statusline, hook secret-guard,
│                             #   modify_settings.json, skills/ (symlinks)
├── dot_copilot/              # copilot-instructions.md → AGENTS.md, skills/ (symlinks)
├── .chezmoidata/skills.yaml  # skills tiers choisis (source + commit épinglé)
└── .chezmoiexternal.toml.tmpl
docs/adr/                     # décisions d'architecture
CONTEXT.md                    # glossaire
```

### Agents IA

- **Instructions globales** : `~/.agents/AGENTS.md`, importé par `~/.claude/CLAUDE.md` et lié depuis `~/.copilot/copilot-instructions.md`.
- **Skills** : choisis un par un dans `home/.chezmoidata/skills.yaml`, téléchargés à un commit épinglé dans `~/.agents/skills/`, exposés par des symlinks dans `~/.claude/skills/` et `~/.copilot/skills/`.
- **secret-guard** : hook `UserPromptSubmit` de Claude Code qui bloque un prompt contenant un token ou une clé privée.
- La conf d'un outil n'est déployée que s'il est installé.

## Décisions

- [0001 — chezmoi pour les dotfiles, le gestionnaire natif pour les paquets](docs/adr/0001-chezmoi-pour-les-dotfiles-nix-pour-les-paquets.md)
- [0002 — Couches symétriques](docs/adr/0002-couches-symetriques.md)
- [0003 — modify_ et CLI pour les fichiers mutables](docs/adr/0003-modify-et-cli-pour-les-fichiers-mutables.md)

Nouvelle machine ou nouvelle couche : [docs/nouveau-poste.md](docs/nouveau-poste.md).
