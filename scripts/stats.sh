#!/bin/bash
# Lit le journal du conteneur site, en gardant seulement les lignes de requêtes (elles contiennent "HTTP/")
logs=$(docker logs site 2>/dev/null | grep "HTTP/")
# Si le conteneur n'existe pas ou n'a reçu aucune visite, le journal est vide
if [ -z "$logs" ]; then
  # On affiche un message clair
  echo "Aucune statistique : le conteneur site n'existe pas ou n'a reçu aucune visite"
  # On s'arrête avec un code d'erreur
  exit 1
fi
