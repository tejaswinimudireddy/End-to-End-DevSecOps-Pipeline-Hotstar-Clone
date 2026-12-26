
#!/bin/bash

set -e

# Replace with your Docker Hub username
DOCKERHUB_USERNAME="YOUR_DOCKERHUB_USERNAME"

IMAGE_NAME="hotstar-clone"
IMAGE_TAG="latest"

FULL_IMAGE="$DOCKERHUB_USERNAME/$IMAGE_NAME:$IMAGE_TAG"

echo "Preparing Docker image for Docker Hub..."

if ! command -v docker &> /dev/null; then
    echo "Docker is not installed."
    exit 1
fi

if [ "$DOCKERHUB_USERNAME" = "YOUR_DOCKERHUB_USERNAME" ]; then
    echo "Please update DOCKERHUB_USERNAME in this script."
    exit 1
fi

echo "Logging in to Docker Hub..."
docker login

echo "Tagging Docker image..."
docker tag "$IMAGE_NAME:$IMAGE_TAG" "$FULL_IMAGE"

echo "Pushing Docker image..."
docker push "$FULL_IMAGE"

echo "Docker image pushed successfully!"
echo "Image: $FULL_IMAGE"
