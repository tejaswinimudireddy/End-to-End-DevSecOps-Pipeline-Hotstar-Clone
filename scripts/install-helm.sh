
#!/bin/bash

set -e

echo "Installing Helm..."

sudo apt-get update
sudo apt-get install -y curl

# Download and run official Helm installation script
curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 \
  -o get_helm.sh

chmod 700 get_helm.sh
./get_helm.sh

# Remove installer
rm -f get_helm.sh

# Verify installation
helm version

echo "Helm installation completed!"
