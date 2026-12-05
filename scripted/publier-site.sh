#!/usr/bin/env bash
# Publie le site de présentation (dossier site/) sur https://mydevoirs.manastria.fr/
#
#   scripted/publier-site.sh --essai   # montre ce qui serait envoyé ou supprimé
#   scripted/publier-site.sh           # publie
#
# Il faut rclone avec le partage « infomaniak-web » (SFTP). Ne jamais viser plus large
# que le dossier mydevoirs/ : son parent contient d'autres sites et les cours.
set -euo pipefail
cd "$(dirname "$0")/.."

DISTANT="infomaniak-web:sites/manastria.fr/mydevoirs"

python3 site/verifier.py

OPTIONS=(--exclude "/verifier.py" --exclude "/.nojekyll" --exclude "__pycache__/**" --checksum --verbose)
[ "${1:-}" = "--essai" ] && OPTIONS+=(--dry-run)
rclone sync site "$DISTANT" "${OPTIONS[@]}"
