
#!/bin/bash

set -e

echo "Starting Grafana..."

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

# Start Grafana using the monitoring configuration
docker compose -f monitoring/docker-compose.yml up -d grafana

echo "Grafana started successfully!"
echo "Access Grafana at: http://localhost:3001"
echo "Default username: admin"
echo "Default password: admin"
echo "Change the default password after your first login."
