# Dotfiles

Mes dotfiles de poste (shell, outils IA), versionnés avec chezmoi et empilés en couches pour qu'un même socle public serve partout, complété par des couches privées selon la machine.

## Language

### Organisation

**Couche** :
Un repo de dotfiles et l'instance chezmoi qui l'applique (config et état propres). Les couches s'appliquent dans l'ordre sur une machine : `perso` d'abord, puis les autres.
_Avoid_ : layer, profil, overlay

**Couche perso** :
La couche de base, publique (ce repo). Ne contient rien de propre à une machine, un réseau ou un employeur, et ne nomme jamais les autres couches.
_Avoid_ : couche publique, base

**Point d'extension** :
Un emplacement que la couche perso prévoit pour que les autres couches complètent sa conf sans toucher à ses fichiers (ex. `~/.zshrc.d/*.zsh`).
_Avoid_ : hook, plugin, drop-in (accepté à l'oral)

**Poste** :
Une machine interactive sur laquelle on applique des couches (le portable perso, le portable du boulot).
_Avoid_ : machine, host

**Serveur** :
Une machine sans couches : son shell est géré de façon déclarative par la conf système, jamais par chezmoi.

### Fichiers mutables

**Fichier mutable** :
Un fichier de conf que l'outil réécrit lui-même (ex. `~/.claude/settings.json`). Aucune couche ne le possède en entier.
_Avoid_ : fichier partagé

**Clé gérée** :
Une clé d'un fichier mutable dont une couche impose la valeur, via un script `modify_` qui ne touche qu'à ses propres clés. Plusieurs couches peuvent gérer des clés différentes du même fichier mutable.
_Avoid_ : override, patch

### Outils IA

**Instructions globales** :
Les règles communes à tous mes agents (`~/.agents/AGENTS.md`), importées ou liées par chaque outil (Claude Code, Copilot CLI).
_Avoid_ : prompt système, CLAUDE.md (qui n'en est qu'un consommateur)

**Skill choisi** :
Un skill tiers explicitement listé (source + commit épinglé) ; seuls les skills choisis sont installés, jamais un repo de skills entier.
_Avoid_ : skill installé
