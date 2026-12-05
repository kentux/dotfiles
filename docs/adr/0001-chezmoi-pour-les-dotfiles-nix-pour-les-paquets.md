# chezmoi pour les dotfiles, le gestionnaire de paquets natif pour le reste

Les dotfiles des postes (zsh, starship, atuin, confs Claude Code / Copilot CLI, instructions et skills des agents) sont gérés par chezmoi ; les paquets restent à la charge du gestionnaire de chaque machine (Nix/home-manager sur NixOS, Homebrew et le self-service d'entreprise sur macOS).

home-manager gérait déjà zsh sur le poste NixOS et aurait pu tout gérer, mais : le portable du boulot n'a pas Nix en pratique, et les outils IA réécrivent leurs propres fichiers de conf, ce que des symlinks en lecture seule vers `/nix/store` empêchent. chezmoi écrit de vrais fichiers, tourne partout, et sait fusionner des clés dans un fichier mutable. Les serveurs ne sont pas concernés : leur shell reste déclaratif côté Nix, pour ne pas dépendre d'une étape manuelle par machine.
