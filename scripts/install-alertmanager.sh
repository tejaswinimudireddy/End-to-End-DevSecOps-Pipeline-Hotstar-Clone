
#!/bin/bash

set -e

echo "Starting Alertmanager..."

# Check Docker
if ! command -v docker &> /dev/null; then
    echo "Docker is not installed. Please install Docker first."
    exit 1
fi

# Check Docker Compose
if ! docker compose version &> /dev/null; then
    echo "Docker Compose is not available."
    exit 1
fi

# Start Alertmanager
docker compose -f monitoring/docker-compose.yml up -d alertmanager

echo "Alertmanager started successfully!"
echo "Access Alertmanager at: http://localhost:9093"
