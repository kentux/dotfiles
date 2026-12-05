# Couches symétriques : une instance chezmoi par repo

Chaque couche (perso public, et des couches privées selon la machine) est un repo indépendant appliqué par sa propre instance chezmoi (`~/.config/chezmoi-<couche>/`), dans l'ordre, par le wrapper `dot`. Les couches privées complètent la couche perso par des **points d'extension** ; un fichier n'appartient qu'à une couche, sauf les fichiers mutables où chaque couche ne fusionne que ses clés.

Alternatives écartées : un repo unique privé avec des templates `if .work` (plus rien de public) ; un repo privé qui tire des fichiers précis du repo public via `.chezmoiexternal` (une seule instance, mais renommer un fichier ou ajouter un attribut chezmoi côté public casse le privé, et le privé doit énumérer ce qu'il importe) ; le repo public qui tire le privé (il devrait en connaître l'URL). Le coût retenu est un petit wrapper et une config par couche.
