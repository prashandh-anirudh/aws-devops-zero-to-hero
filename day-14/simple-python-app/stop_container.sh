#!/bin/bash
set -e

echo "Stopping existing Flask container..."

docker rm -f flask-app 2>/dev/null || true

echo "Container stopped"
