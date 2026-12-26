
#!/bin/bash

set -e

echo "Starting Prometheus..."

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

# Start Prometheus using the monitoring configuration
docker compose -f monitoring/docker-compose.yml up -d prometheus

echo "Prometheus started successfully!"
echo "Access Prometheus at: http://localhost:9090"
