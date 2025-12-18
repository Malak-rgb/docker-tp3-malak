#Nettoyage des containers 
docker stop http script data 2>/dev/null
docker rm http script data 2>/dev/null

#Build de l'image avec l extension mysqli
docker build -t php-tp3-mysqli .

#Lancement DATA
docker run -d --name data --network net-tp3 \
  -e MARIADB_RANDOM_ROOT_PASSWORD=yes \
  -e MARIADB_DATABASE=tp_db \
  -v "/$(pwd)/src/create.sql:/docker-entrypoint-initdb.d/create.sql" \
  mariadb:latest

#Lancement SCRIPT
docker run -d --name script --network net-tp3 \
  -v "/$(pwd)/src:/app" \
  php-tp3-mysqli

#Lancement HTTP
# Note le ../ pour aller chercher la config dans l étape d'à côté
docker run -d --name http --network net-tp3 \
  -p 8080:80 \
  -v "/$(pwd)/src:/app" \
  -v "/$(pwd)/../etape1/config/default.conf:/etc/nginx/conf.d/default.conf" \
  nginx:latest
