# Part de l'image officielle qui contient PHP 8.4 et le serveur Apache
FROM php:8.4-apache
# Copie uniquement le dossier site/ dans le dossier publié par Apache
COPY site/ /var/www/html/

# Documente que le conteneur écoute sur le port 80
EXPOSE 80