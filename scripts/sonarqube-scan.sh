
#!/bin/bash

set -e

echo "Starting SonarQube code analysis..."

# Check SonarScanner
if ! command -v sonar-scanner &> /dev/null; then
    echo "SonarScanner is not installed."
    exit 1
fi

# Check SonarQube server
SONAR_HOST_URL="${SONAR_HOST_URL:-http://localhost:9000}"

if ! curl -fsS "$SONAR_HOST_URL/api/system/status" > /dev/null; then
    echo "SonarQube server is not reachable."
    exit 1
fi

# Check project configuration
if [ ! -f "security/sonar-project.properties" ]; then
    echo "SonarQube configuration file not found."
    exit 1
fi

# Run analysis
sonar-scanner \
    -Dproject.settings=security/sonar-project.properties \
    -Dsonar.host.url="$SONAR_HOST_URL"

echo ""
echo "SonarQube analysis submitted successfully!"
echo "Dashboard: $SONAR_HOST_URL"

