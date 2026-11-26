#!/usr/bin/env bash
set -e

cd /opt/oraksil

docker compose \
  --env-file .env.osaka \
  -f docker-compose.yml \
  -f docker-compose.osaka.yml \
  up -d --no-build \
  db mq turn azumma esekki gipan orakki caddy


