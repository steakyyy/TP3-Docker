#etape1

echo "Suppression anciens containers"
docker rm -f http script 2>/dev/null

echo "Création réseau"
docker network rm docker-tp 2>/dev/null
docker network create docker-tp

echo "Build du container PHP"
docker build -t php-e1 ./php

echo "Lancement container PHP"
docker run -d \
    --name script \
    --network docker-tp \
    -v $(pwd -W)/app:/app \
    php-e1

echo "Lancement container NGINX"
docker run -d \
    --name http \
    --network docker-tp \
    -p 8080:80 \
    -v $(pwd -W)/app:/app \
    -v $(pwd -W)/nginx/default.conf:/etc/nginx/conf.d/default.conf \
    nginx

echo "etape1 lancé : http://localhost:8080/"
docker ps
