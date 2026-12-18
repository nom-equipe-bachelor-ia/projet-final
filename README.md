# Projet final Linux – équipe Hana, Eva, Noa

## Le projet

Le site de présentation de notre équipe, livré dans une image Docker (`php:8.4-apache`) et lancé dans un conteneur sur notre serveur Linux.
Deux scripts bash permettent de le mettre à jour en une commande (`deploy.sh`) et d'analyser sa fréquentation (`stats.sh`).
Tout le travail est passé par des issues et des pull requests relues sur GitHub.

## Installation sur un serveur neuf

Prérequis : un serveur Ubuntu (WSL ou Multipass) avec Git et Docker installés.

```bash
# 1. Cloner le dépôt dans ~/serveur
mkdir -p ~/serveur
cd ~/serveur
git clone https://github.com/nom-equipe-bachelor-ia/projet-final.git
cd projet-final

# 2. Vérifier que les scripts sont exécutables (doit afficher -rwxr-xr-x)
ls -l scripts/

# 3. Ajouter le domaine local : ajouter la ligne "127.0.0.1 equipe-ia.test"
sudo nano /etc/hosts

# 4. Premier déploiement
./scripts/deploy.sh

# 5. Vérifier que le site répond
curl http://equipe-ia.test:8081
```

Le site est ensuite accessible sur le port 8081 : http://equipe-ia.test:8081

## Les scripts

### `scripts/deploy.sh`
Met le site à jour en une commande :
1. se place dans le dépôt et récupère les dernières modifications (`git pull`) ;
2. reconstruit l'image `projet-final` (`docker build`) ;
3. supprime l'ancien conteneur `site` et en lance un nouveau sur le port 8081 ;
4. attend 2 secondes que Apache démarre, puis vérifie avec `curl` que le site répond :
   affiche « Déploiement réussi », ou un message d'échec et `exit 1`.

### `scripts/stats.sh`
Analyse la fréquentation du site à partir du journal du conteneur (`docker logs site`) :
- le nombre de requêtes ;
- le nombre d'erreurs 404 ;
- l'IP la plus active ;
- la page la plus demandée.

Si le conteneur n'existe pas ou n'a reçu aucune visite, il affiche un message clair et s'arrête avec `exit 1`.

## Qui a fait quoi

| Membre | Pull requests (autrice) | Relectures |
|---|---|---|
| **Hana** | le site (`site/`), `stats.sh`, le titre du README (conflit résolu), l'attente d'Apache dans `deploy.sh`, le README | Dockerfile (#7), `deploy.sh` (#8) |
| **Eva** | `Dockerfile` et `.dockerignore` | la mise en forme du README |
| **Noa** | `scripts/deploy.sh` | le site (#6), le titre du README (#9, #11), `stats.sh` (#10), l'attente d'Apache (#13), le README (#14) |

## Captures

### `./scripts/deploy.sh` qui réussit
![deploy](deploy.png)

### `./scripts/stats.sh`
![stats](stats.png)

### `curl http://equipe-ia.test:8081`
![curl](curl.png)
