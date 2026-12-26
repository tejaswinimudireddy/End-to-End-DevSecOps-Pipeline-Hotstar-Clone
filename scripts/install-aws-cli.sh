
#!/bin/bash

set -e

echo "Installing AWS CLI..."

sudo apt-get update
sudo apt-get install -y curl unzip

# Download AWS CLI version 2
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" \
  -o "awscliv2.zip"

# Extract downloaded file
unzip -q awscliv2.zip

# Install AWS CLI
sudo ./aws/install

# Clean installation files
rm -rf aws awscliv2.zip

# Verify installation
aws --version

echo "AWS CLI installation completed!"
