#!/usr/bin/env bash
set -e

cd /opt/oraksil

docker compose \
  --env-file .env.osaka \
  -f docker-compose.yml \
  -f docker-compose.osaka.yml \
  stop


