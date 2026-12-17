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
# Compte les lignes du journal : une ligne = une requête
echo "Requêtes : $(echo "$logs" | grep -c "HTTP/")"
# Garde le champ 9 (le code de réponse) et compte les 404
echo "Erreurs 404 : $(echo "$logs" | cut -d' ' -f9 | grep -c "^404$")"
# Garde le champ 1 (l'IP), compte chaque IP, trie du plus grand au plus petit, garde la première, puis ne garde que l'IP
echo "IP la plus active : $(echo "$logs" | cut -d' ' -f1 | sort | uniq -c | sort -rn | head -1 | tr -s ' ' | cut -d' ' -f3)"
# Même principe avec le champ 7 (la page demandée)
echo "Page la plus demandée : $(echo "$logs" | cut -d' ' -f7 | sort | uniq -c | sort -rn | head -1 | tr -s ' ' | cut -d' ' -f3)"
