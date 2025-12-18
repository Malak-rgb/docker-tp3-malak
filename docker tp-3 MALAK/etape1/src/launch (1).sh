#Nettoyage des containers précédent
docker stop http script 2>/dev/null
docker rm http script 2>/dev/null

#Création du réseau commu
docker network create net-tp3 2>/dev/null || true

#Lancement du container script
#Montage du dossier src dans /app 
docker run -d --name script --network net-tp3 \
  -v "$(pwd)/src:/app" \
  php:7.4-fpm

#Lancement du container HTTP (Nginx) 
#Montage du code et de la config personnalisé
docker run -d --name http --network net-tp3 \
  -p 8080:80 \
  -v "$(pwd)/src:/app" \
  -v "$(pwd)/config/default.conf:/etc/nginx/conf.d/default.conf" \
  nginx:latest
