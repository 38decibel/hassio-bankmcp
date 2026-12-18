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

# Vérifié dans l'image : le code est dans /app et le script "start" de package.json est "node src/server.ts"
cd /app
exec node src/server.ts
