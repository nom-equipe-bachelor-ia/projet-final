#!/bin/bash
# Lit le journal du conteneur site, en gardant seulement les lignes de requêtes (elles contiennent "HTTP/")
logs=$(docker logs site 2>/dev/null | grep "HTTP/")
