Skip to content
nom-equipe-bachelor-ia
projet-final
Repository navigation
Code
Issues
1
 (1)
Pull requests
Agents
Actions
Projects
Wiki
projet-final
/

in
main

Edit

Preview
Indent mode

Indent size

Line wrap mode

Editing README.md file contents
 
1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
46
47
48
49
50
51
52
53
54
55
56
57
58
59

Projet final Linux – équipe Hana, Eva, Noa
Le projet
Le site de présentation de notre équipe, livré dans une image Docker (php:8.4-apache) et lancé dans un conteneur sur notre serveur Linux. Deux scripts bash permettent de le mettre à jour en une commande (deploy.sh) et d'analyser sa fréquentation (stats.sh). Tout le travail est passé par des issues et des pull requests relues sur GitHub.

Installation sur un serveur neuf
Prérequis : un serveur Ubuntu (WSL ou Multipass) avec Git et Docker installés.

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
Les scripts
scripts/deploy.sh
Met le site à jour en une commande :

se place dans le dépôt et récupère les dernières modifications (git pull) ;
reconstruit l'image projet-final (docker build) ;
supprime l'ancien conteneur site et en lance un nouveau sur le port 8081 ;
attend 2 secondes que Apache démarre, puis vérifie avec curl que le site répond : affiche « Déploiement réussi », ou un message d'échec et exit 1.
scripts/stats.sh
Analyse la fréquentation du site à partir du journal du conteneur (docker logs site) :

le nombre de requêtes ;
le nombre d'erreurs 404 ;
l'IP la plus active ;
la page la plus demandée.
Si le conteneur n'existe pas ou n'a reçu aucune visite, il affiche un message clair et s'arrête avec exit 1.

Qui a fait quoi
Membre	Pull requests (autrice)	Relectures
Hana	le site (site/), stats.sh, le titre du README (conflit résolu), l'attente d'Apache dans deploy.sh, ce README	Dockerfile (#7), deploy.sh (#8)
Eva	Dockerfile et .dockerignore	ce README
Noa	scripts/deploy.sh	le site (#6), le titre du README (#9, #11), stats.sh (#10), l'attente d'Apache (#13)
Captures
./scripts/deploy.sh qui réussit
deploy

./scripts/stats.sh
stats

curl http://equipe-ia.test:8081
curl



Use Control + Shift + m to toggle the tab key moving focus. Alternatively, use esc then tab to move to the next interactive element on the page.

Attach files by dragging & dropping, selecting or pasting them.
