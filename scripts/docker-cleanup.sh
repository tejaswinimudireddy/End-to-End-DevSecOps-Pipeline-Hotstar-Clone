
#!/bin/bash

set -e

echo "Starting Docker cleanup..."

if ! command -v docker &> /dev/null; then
    echo "Docker is not installed."
    exit 1
fi

echo "Removing stopped containers..."
docker container prune -f

echo "Removing dangling images..."
docker image prune -f

echo ""
echo "Docker cleanup completed!"

echo "Current Docker disk usage:"
docker system df
