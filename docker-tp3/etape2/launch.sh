#!/bin/bash

echo "Suppression anciens containers"
docker rm -f http script data 2>/dev/null

echo "Création réseau"
docker network rm docker-tp 2>/dev/null
docker network create docker-tp

echo "Lancement container MariaDB"
docker run -d \
    --name data \
    --network docker-tp \
    -e MARIADB_RANDOM_ROOT_PASSWORD=yes \
    -v "$(pwd -W)/create.sql:/docker-entrypoint-initdb.d/create.sql" \
    mariadb

echo "Build du container PHP"
docker build -t php-e2 ./php

echo "Lancement container PHP"
docker run -d \
    --name script \
    --network docker-tp \
    -v "$(pwd -W)/app:/app" \
    php-e2

echo "Lancement container NGINX"
docker run -d \
    --name http \
    --network docker-tp \
    -p 8080:80 \
    -v "$(pwd -W)/app:/app" \
    -v "$(pwd -W)/nginx/default.conf:/etc/nginx/conf.d/default.conf" \
    nginx

echo ""
echo "etape2 lancé :"
echo "   - phpinfo : http://localhost:8080/"
echo "   - test CRUD : http://localhost:8080/test.php"
docker ps
