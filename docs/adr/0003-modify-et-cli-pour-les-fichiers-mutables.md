# modify_ et CLI des outils pour les fichiers mutables

`~/.claude/settings.json` est un **fichier mutable** : chaque couche y impose ses **clés gérées** par un script `modify_` (jq) qui laisse le reste intact, et les serveurs MCP sont enregistrés par des scripts `run_onchange_` qui appellent `claude mcp add` plutôt qu'en éditant `~/.claude.json`.

Gérer ces fichiers en entier (fichier chezmoi classique) écraserait à chaque apply ce que l'outil y écrit (thème, permissions, plugins) et rendrait `chezmoi diff` bruyant ; centraliser des fragments de toutes les couches dans un seul script de fusion imposerait un ordre d'application et une connaissance des autres couches à la couche perso. `~/.claude.json` mélange config et état interne volumineux : seule la CLI de l'outil y écrit.
