#!/usr/bin/env bash
# Pull image from github compose registry
set -euo pipefail

DEPLOY_DIR="/srv/dev-disk-by-uuid-e4cf455c-238f-442d-a08f-9ddf45850684/_compose/cheatsheet-tutorial-github-ci-cd"

cd "$DEPLOY_DIR"

echo "[$(date -Is)] Checking Job Tracker image"

docker compose pull

echo "[$(date -Is)] Applying container updates"

docker compose up -d --remove-orphans

echo "[$(date -Is)] Current container status"

docker compose ps

echo "[$(date -Is)] Update check completed"