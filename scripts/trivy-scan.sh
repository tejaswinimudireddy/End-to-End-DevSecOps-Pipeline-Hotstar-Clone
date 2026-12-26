
#!/bin/bash

set -e

IMAGE_NAME="hotstar-clone:latest"

echo "Starting Trivy Docker image security scan..."

# Check Trivy
if ! command -v trivy &> /dev/null; then
    echo "Trivy is not installed."
    exit 1
fi

# Check Docker image
if ! docker image inspect "$IMAGE_NAME" &> /dev/null; then
    echo "Docker image not found: $IMAGE_NAME"
    echo "Build the image first using scripts/docker-build.sh."
    exit 1
fi

# Create reports directory
mkdir -p reports

# Scan image and save report
trivy image \
    --severity HIGH,CRITICAL \
    --format table \
    --output reports/trivy-image-report.txt \
    "$IMAGE_NAME"

echo ""
echo "Trivy scan completed!"
echo "Report saved at: reports/trivy-image-report.txt"
