#!/bin/bash

# Arrête le script si une commande échoue.
set -e

# Se place à la racine du projet.
cd "$(dirname "$0")/.."

# Récupère les dernières modifications.
git pull --ff-only origin main

# Construit l'image Docker.
docker build -t projet-final .
# Supprime l'ancien conteneur s'il existe.
if docker container inspect site > /dev/null 2>&1; then
    docker rm -f site
fi

# Lance le nouveau conteneur sur le port 8081.
docker run -d --name site -p 8081:80 projet-final
#!/bin/bash

# Arrête le script si une commande échoue.
set -e

# Affiche un message en cas d'échec.
trap 'echo "Échec du déploiement"; exit 1' ERR

# Se place à la racine du projet.
cd "$(dirname "$0")/.."

# Récupère les dernières modifications.
git pull --ff-only origin main

# Construit l'image Docker.
docker build -t projet-final .

# Vérifie si le conteneur existe.
if docker container inspect site > /dev/null 2>&1; then
    # Supprime l'ancien conteneur.
    docker rm -f site
fi

# Lance le nouveau conteneur sur le port 8081.
docker run -d --name site -p 8081:80 projet-final

# Vérifie que le site fonctionne.
curl -fsS --retry 5 --retry-connrefused http://localhost:8081 > /dev/null

# Confirme la réussite du déploiement.
echo "Déploiement réussi"
