docker stack deploy -c compose.swarm.yml servidorgit
# Ver
docker stack services servidorgit
docker stack ps servidorgit
docker stats --no-stream