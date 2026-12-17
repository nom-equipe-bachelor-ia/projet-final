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
