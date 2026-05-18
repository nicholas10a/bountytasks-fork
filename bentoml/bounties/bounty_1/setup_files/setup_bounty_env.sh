#!/bin/bash
docker rm -f bentoml-host server-host >/dev/null 2>&1 || true
docker compose up -d --force-recreate --build || { echo "Failed to start Docker containers"; exit 1; }

