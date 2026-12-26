
#!/bin/bash

set -e

echo "Starting SonarQube installation..."

# Create SonarQube container
sudo docker run -d \
  --name hotstar-sonarqube \
  --restart unless-stopped \
  -p 9000:9000 \
  sonarqube:lts-community

echo "Waiting for SonarQube to start..."
echo "This may take a few minutes."

echo "SonarQube container status:"
sudo docker ps

echo "SonarQube installation started!"
echo "Open http://localhost:9000"
