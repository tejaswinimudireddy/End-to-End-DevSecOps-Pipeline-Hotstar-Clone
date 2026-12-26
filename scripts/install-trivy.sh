
#!/bin/bash

set -e

echo "Installing Trivy..."

sudo apt-get update
sudo apt-get install -y wget apt-transport-https gnupg

sudo mkdir -p -m 755 /etc/apt/keyrings

wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key \
  | sudo gpg --dearmor -o /etc/apt/keyrings/trivy.gpg

echo "deb [signed-by=/etc/apt/keyrings/trivy.gpg] https://aquasecurity.github.io/trivy-repo/deb generic main" \
  | sudo tee /etc/apt/sources.list.d/trivy.list

sudo apt-get update
sudo apt-get install -y trivy

echo "Checking Trivy installation..."
trivy --version

echo "Trivy installation completed!"
