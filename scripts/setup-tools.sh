
#!/bin/bash

set -e

echo "Updating Ubuntu packages..."
sudo apt update

echo "Installing basic dependencies..."
sudo apt install -y curl wget git unzip ca-certificates

echo "Installing Docker..."
sudo apt install -y docker.io

sudo systemctl enable docker
sudo systemctl start docker

echo "Installing Java..."
sudo apt install -y openjdk-21-jdk

echo "Installing Node.js and npm..."
sudo apt install -y nodejs npm

echo "Checking installed versions..."

git --version
docker --version
java -version
node --version
npm --version

echo "Basic DevOps tools installation completed!"
