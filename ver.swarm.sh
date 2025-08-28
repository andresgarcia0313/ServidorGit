#!/bin/bash
echo "===== Visualizar elementos del Docker Swarm ====="
echo "===== Verificando estado del Docker Swarm ====="
docker node ls

echo -e "\n===== Listando servicios en el Swarm ====="
docker service ls

echo -e "\n===== Listando Tareas de servicios en el Swarm ====="
docker service ps

echo -e "\n===== Listando stacks ====="
docker stack ls

echo -e "\n===== Listando contenedores ====="
docker ps -a

echo -e "\n===== Listando volúmenes ====="
docker volume ls

echo -e "\n===== Listando redes ====="
docker network ls

echo -e "\n===== Listando imágenes ====="
docker images

echo -e "\n===== Listando secretos ====="
docker secret ls

echo -e "\n===== Listando configs ====="
docker config ls

echo -e "\n===== Listando plugins ====="
docker plugin ls

echo -e "\n===== Listando nodos ====="
docker node ls

echo -e "\n===== Resumen del uso de disco ====="
docker system df

echo -e "\n===== Info del motor de docker swarm ====="
docker info

echo -e "\n===== Prune preview (Qué se podría limpiar) ====="
docker system df -v

echo -e "\n===== Detalles de contextos y entornos ====="
docker context ls

echo -e "\n===== Limpiando cache de las construcciones ====="
docker builder prune -a