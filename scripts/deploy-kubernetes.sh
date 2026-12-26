
#!/bin/bash

set -e

echo "Starting Hotstar Kubernetes deployment..."

# Check kubectl
if ! command -v kubectl &> /dev/null; then
    echo "kubectl is not installed."
    exit 1
fi

# Check Kubernetes cluster connection
if ! kubectl cluster-info &> /dev/null; then
    echo "Cannot connect to Kubernetes cluster."
    exit 1
fi

# Apply Deployment and Service
kubectl apply -f kubernetes/deployment.yaml
kubectl apply -f kubernetes/service.yaml

# Wait for deployment
kubectl rollout status deployment/hotstar-deployment

echo ""
echo "Deployment completed!"
echo "Checking Kubernetes resources..."

kubectl get deployments
kubectl get pods
kubectl get services

echo "Hotstar Kubernetes deployment finished."
