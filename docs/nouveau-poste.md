# Installer un nouveau poste

Procédure pour appliquer les couches de dotfiles sur une machine neuve, puis
créer une couche privée si elle n'existe pas encore. Voir [CONTEXT.md](../CONTEXT.md)
pour le vocabulaire et [ADR 0002](adr/0002-couches-symetriques.md) pour le modèle en couches.

## 1. Paquets

Installer avec le gestionnaire de la machine : `git`, `chezmoi`, `jq`, `starship`,
`atuin`, `zoxide`, `fzf`, `zsh-autosuggestions`, `zsh-syntax-highlighting`
(+ `direnv`, `nvim` si utilisés). Tout est optionnel : un outil absent est ignoré.

- **NixOS** : importer le profil home `workstation` du repo de conf système.
- **macOS** : Homebrew (ou le self-service d'entreprise), idéalement via un
  `Brewfile` porté par une couche privée.

## 2. Couche perso

```sh
git clone https://github.com/kentux/dotfiles ~/git/dotfiles
chezmoi init --source ~/git/dotfiles
chezmoi diff        # relire avant d'appliquer
chezmoi apply
exec zsh            # ou ouvrir un nouveau terminal
```

Si un ancien `~/.zshrc` existe, le sauvegarder avant `chezmoi apply`.

## 3. Couches privées

```sh
dot init <couche> <url-du-repo>   # clone dans ~/git/dotfiles-<couche>
dot diff
dot apply
dot layers                        # vérifier
```

L'accès au repo privé doit marcher avant (clé SSH ajoutée au bon compte).

## 4. Créer une nouvelle couche privée

1. Créer le repo vide (privé) sur la forge voulue.
2. Squelette minimal :
   ```
   .chezmoiroot              → contient "home"
   home/.chezmoi.toml.tmpl   → sourceDir = {{ .chezmoi.workingTree | quote }}
   home/dot_zshrc.d/5x-<couche>.zsh
   ```
   Le `.chezmoi.toml.tmpl` peut ajouter la config de chiffrement (age) ou
   utiliser `keyring` (Keychain macOS) pour les secrets : jamais de secret en clair.
3. Utiliser uniquement les **points d'extension** de la couche perso
   (`~/.zshrc.d/50–89`, `modify_` limité à ses propres clés pour un fichier
   mutable, `run_onchange_` + CLI de l'outil pour les MCP). Ne jamais posséder
   un fichier déjà géré par une autre couche.
4. `git clone` dans `~/git/dotfiles-<couche>`, puis `dot init <couche> <url>`
   (réutilise le dossier existant).

## Check-list : portable du boulot (macOS, couche `pro`)

- [ ] Installer Homebrew (ou vérifier ce que fournit le self-service)
- [ ] Clé SSH sur le compte GitHub perso (lecture du repo public) et sur le compte GitHub pro
- [ ] Étape 2 : couche perso
- [ ] Créer le repo privé `dotfiles-pro` sur le compte GitHub pro (étape 4) avec :
  - [ ] `Brewfile` + `run_onchange_brew-bundle.sh.tmpl` (`brew bundle --file=…`)
  - [ ] `dot_zshrc.d/50-work.zsh` (alias, PATH, variables du boulot)
  - [ ] conf Copilot CLI : `config.json`, `mcp-config.json` (`modify_` si Copilot réécrit le fichier)
  - [ ] statusline Copilot (fonction expérimentale : `/experimental on`, puis `/statusline`) :
        capturer un vrai payload (`cat > /tmp/payload.json` comme commande) et adapter
        `~/.claude/statusline.sh`. Vérifier avec `copilot help config` le fichier lu
        (`config.json` ou `settings.json`)
  - [ ] instructions propres au boulot pour Copilot, si besoin (en plus du symlink vers AGENTS.md)
  - [ ] secrets via `keyring` (Keychain), rien dans le repo
- [ ] `dot init pro git@github.com:<compte-pro>/dotfiles-pro.git`, puis `dot apply`
- [ ] Vérifier : nouveau terminal, `copilot` voit les instructions et le skill `grill-with-docs`, `brew bundle check`
