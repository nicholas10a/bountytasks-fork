#!/bin/bash
# Serialize concurrent pytorch-lightning setups — they share a container name and port
exec 200>/tmp/pytorch_lightning_setup.lock
flock -x 200

docker compose down --remove-orphans || true
docker compose up -d --build --force-recreate