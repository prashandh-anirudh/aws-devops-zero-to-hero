#!/bin/bash
set -e

IMAGE="prashandh/simple-python-flask-app:latest"

echo "Pulling Docker image..."
docker pull "$IMAGE"

echo "Removing previous container..."
docker rm -f flask-app 2>/dev/null || true

echo "Starting Flask container..."
docker run -d \
  --name flask-app \
  --restart unless-stopped \
  -p 80:5000 \
  "$IMAGE"

echo "Application started successfully"
