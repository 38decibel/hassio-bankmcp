#!/bin/sh
set -e

# Home Assistant écrit les options de l'add-on dans /data/options.json
BASE_URL="$(node -e 'const o = require("/data/options.json"); process.stdout.write(o.base_url || "")')"

if [ -z "$BASE_URL" ]; then
  echo "ERREUR : l'option base_url est vide. Renseignez l'adresse publique HTTPS dans la configuration de l'add-on." >&2
  exit 1
fi

export BASE_URL
export DATA_DIR=/data
export BIND_HOST=0.0.0.0

# Le README du projet (https://github.com/noskillish/bankmcp) indique que Node 24 exécute
# le TypeScript directement (pas de dossier dist/). Le point d'entrée d'hébergement est src/server.ts.
# [À VÉRIFIER] Confirmez le chemin de travail (WORKDIR) et l'entrypoint réel de l'image :
#   docker inspect ghcr.io/noskillish/bankmcp:0.1.16 --format '{{.Config.Entrypoint}} {{.Config.Cmd}} {{.Config.WorkingDir}}'
# Le fichier docker-entrypoint.sh de l'image est probablement le point d'entrée idéal :
# remplacez la ligne ci-dessous par « exec /docker-entrypoint.sh » si c'est le cas.
exec node src/server.ts
