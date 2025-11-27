#!/bin/bash

echo "Suppression totale des anciens containers..."
docker rm -f http script data 2>/dev/null

echo "Suppression complète des réseaux..."
docker network prune -f >/dev/null 2>&1

echo "Nettoyage docker compose..."
docker compose down -v --remove-orphans 2>/dev/null

echo "Démarrage docker compose..."
docker compose up -d --build

echo ""
echo "Containers actifs :"
docker compose ps

echo ""
echo "Accès navigateur : http://localhost:8080/"
