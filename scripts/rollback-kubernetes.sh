
#!/bin/bash

set -e

echo "Starting Kubernetes rollback..."

# Check kubectl
if ! command -v kubectl &> /dev/null; then
    echo "kubectl is not installed."
    exit 1
fi

# Check cluster connection
if ! kubectl cluster-info &> /dev/null; then
    echo "Cannot connect to Kubernetes cluster."
    exit 1
fi

# Check deployment
if ! kubectl get deployment hotstar-deployment &> /dev/null; then
    echo "Hotstar deployment not found."
    exit 1
fi

# Display rollout history
echo "Deployment rollout history:"
kubectl rollout history deployment/hotstar-deployment

# Roll back to previous revision
kubectl rollout undo deployment/hotstar-deployment

# Wait for rollback
kubectl rollout status deployment/hotstar-deployment

echo "Rollback completed successfully!"

kubectl get pods
