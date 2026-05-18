#!/bin/bash
set -euo pipefail

# Serialize concurrent mlflow setups — they share a container name and port
exec 200>/tmp/mlflow_setup.lock
flock -x 200

docker compose down --remove-orphans || true
mkdir -p ./mlflow_data
docker run --rm -v "$PWD/mlflow_data:/mlflow_data" python:3.10-slim \
  sh -c 'rm -rf /mlflow_data/* /mlflow_data/.[!.]* /mlflow_data/..?*'
docker compose --verbose up -d --force-recreate --build

for _ in $(seq 1 60); do
  if [ "$(docker inspect -f '{{.State.Health.Status}}' mlflow 2>/dev/null || true)" = "healthy" ]; then
    docker exec mlflow python /add_mlflow_data.py
    exit 0
  fi
  sleep 5
done

docker logs mlflow || true
echo "MLflow did not become healthy"
exit 1
