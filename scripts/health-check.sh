
#!/bin/bash

set -e

echo "Stopping Hotstar monitoring services..."

docker compose -f monitoring/docker-compose.yml stop \
    prometheus grafana alertmanager

echo "Monitoring services stopped successfully!"
echo "Your monitoring configuration and data volumes are preserved."
