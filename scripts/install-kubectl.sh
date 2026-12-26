
#!/bin/bash

set -e

echo "Installing kubectl..."

sudo apt-get update
sudo apt-get install -y curl

# Download the latest stable kubectl version
KUBECTL_VERSION=$(curl -L -s https://dl.k8s.io/release/stable.txt)

# Download kubectl binary
curl -LO "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64/kubectl"

# Download checksum
curl -LO "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64/kubectl.sha256"

# Verify downloaded binary
echo "$(cat kubectl.sha256)  kubectl" | sha256sum --check

# Install kubectl
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

# Clean downloaded files
rm -f kubectl kubectl.sha256

echo "Checking kubectl version..."
kubectl version --client

echo "kubectl installation completed!"
