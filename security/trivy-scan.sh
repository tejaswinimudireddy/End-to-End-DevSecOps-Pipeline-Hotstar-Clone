
#!/bin/bash

echo "Starting Trivy filesystem security scan..."

# Scan project files and dependencies
trivy fs --scanners vuln,misconfig,secret .

echo "Filesystem scan completed."

# Build Docker image
docker build -t hotstar-clone:latest .

echo "Starting Docker image security scan..."

# Scan Docker image
trivy image hotstar-clone:latest

echo "Docker image scan completed."
