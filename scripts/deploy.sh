#!/bin/bash

# Arrête le script si une commande échoue.
set -e

# Se place à la racine du projet.
cd "$(dirname "$0")/.."

# Récupère les dernières modifications.
git pull --ff-only origin main

# Construit l'image Docker.
docker build -t projet-final .
