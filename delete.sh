STACK=${STACK:-gitea}
VOL=${VOL:-gitea_gitea_data}
NET=${NET:-gitea_gitea_net}
IMAGE=${IMAGE:-gitea/gitea:latest}

echo "Eliminando stack: $STACK"
docker stack rm "$STACK" 2>/dev/null || true

echo "Esperando a que se detengan las tareas del stack..."
for i in {1..30}; do
  # Contenedores con nombre del stack aún en ejecución
  RUN=$(docker ps -q --filter "name=${STACK}_" | wc -l | tr -d " ")
  if [ "$RUN" = "0" ]; then
    break
  fi
  sleep 2
done

echo "Eliminando servicios residuales del stack si los hubiera..."
for svc in $(docker service ls --format '{{.Name}}' | grep "^${STACK}_" || true); do
  docker service rm "$svc" 2>/dev/null || true
done

echo "Eliminando red: $NET"
docker network rm "$NET" 2>/dev/null || echo "Red $NET no encontrada o ya eliminada"

echo "Buscando contenedores que usen el volumen $VOL y forzando su eliminación..."
# Intento 1 por filtro de volumen
for c in $(docker ps -a --filter "volume=$VOL" -q 2>/dev/null); do
  docker rm -f "$c" 2>/dev/null || true
done
# Intento 2 por nombre del stack por si el filtro volume no está disponible
for c in $(docker ps -a --filter "name=${STACK}_" -q); do
  docker rm -f "$c" 2>/dev/null || true
done

echo "Eliminando volumen: $VOL"
docker volume rm "$VOL" 2>/dev/null || {
  echo "No se pudo borrar el volumen a la primera. Intentando liberar huellas..."
  # A veces queda un contenedor muerto o un mount colgando
  sleep 2
  # Un último intento
  docker volume rm "$VOL" 2>/dev/null || echo "Volumen $VOL ausente o aún en uso"
}

echo "Eliminando imagen: $IMAGE"
docker image rm "$IMAGE" 2>/dev/null || echo "Imagen $IMAGE no encontrada localmente"

echo "Volúmenes locales vigentes:"
docker volume ls
echo "Listo."