#!/bin/sh
# VERSION DE DIAGNOSTIC (temporaire) : affiche le contenu de l'image au lieu de lancer le serveur.

BASE_URL="$(node -e 'const o = require("/data/options.json"); process.stdout.write(o.base_url || "")')"
if [ -z "$BASE_URL" ]; then
  echo "ERREUR : renseignez base_url dans la configuration de l'add-on." >&2
  exit 1
fi

echo "===== PWD et dossiers racine ====="
pwd
ls -la /
echo "===== Dossiers candidats ====="
ls -la /app /usr/src/app /home/node 2>/dev/null
echo "===== docker-entrypoint.sh ====="
cat /docker-entrypoint.sh 2>/dev/null || echo "(absent)"
echo "===== package.json trouvés ====="
for f in $(find / -maxdepth 3 -name package.json -not -path '*/node_modules/*' 2>/dev/null); do
  echo "--- $f"
  cat "$f"
done
echo "===== FIN DU DIAGNOSTIC ====="

# Garde le conteneur vivant pour laisser le temps de lire les journaux
sleep 3600
