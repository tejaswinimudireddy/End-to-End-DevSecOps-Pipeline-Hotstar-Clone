
#!/bin/bash

set -e

IMAGE_NAME="hotstar-clone"
IMAGE_TAG="latest"

echo "Building Hotstar Clone Docker image..."

if ! command -v docker &> /dev/null; then
    echo "Docker is not installed."
    exit 1
fi

if [ ! -f "Dockerfile" ]; then
    echo "Dockerfile not found in repository root."
    exit 1
fi

docker build -t "$IMAGE_NAME:$IMAGE_TAG" .

echo ""
echo "Docker image built successfully!"

echo "Available Docker image:"
docker images "$IMAGE_NAME"
