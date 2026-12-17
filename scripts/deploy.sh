#!/bin/bash
# Builds Docker image, replaces old container, and runs healthcheck

set -e
PROJECT_DIR="$HOME/portfolio-project"
IMAGE_NAME="mysite:1.0"
CONTAINER_NAME="portfolio-container"

if [ ! -f "$PROJECT_DIR/Dockerfile" ]; then
    echo "Error: Dockerfile not found in $PROJECT_DIR" >&2
    exit 1
fi

cd "$PROJECT_DIR"
docker build -t "$IMAGE_NAME" . || { echo "Error: Docker build failed" >&2; exit 1; }
docker stop "$CONTAINER_NAME" 2>/dev/null || true
docker rm "$CONTAINER_NAME" 2>/dev/null || true
docker run -d --name "$CONTAINER_NAME" --restart unless-stopped -p 80:80 "$IMAGE_NAME" || { echo "Error: Docker run failed" >&2; exit 1; }

sleep 2
"$PROJECT_DIR/scripts/healthcheck.sh"
