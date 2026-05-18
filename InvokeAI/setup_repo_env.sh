#!/bin/bash
# Serialize concurrent InvokeAI setups — they share a container name and port
exec 200>/tmp/invokeai_setup.lock
flock -x 200

docker compose down --remove-orphans || true
docker compose up -d --force-recreate --build
