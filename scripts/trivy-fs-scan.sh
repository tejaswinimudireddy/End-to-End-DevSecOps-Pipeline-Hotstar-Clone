
#!/bin/bash

set -e

echo "Starting Trivy filesystem security scan..."

# Check Trivy
if ! command -v trivy &> /dev/null; then
    echo "Trivy is not installed."
    exit 1
fi

# Create reports directory
mkdir -p reports

# Scan project filesystem
trivy fs \
    --scanners vuln,misconfig,secret \
    --severity HIGH,CRITICAL \
    --format table \
    --output reports/trivy-fs-report.txt \
    .

echo ""
echo "Filesystem scan completed!"
echo "Report saved at: reports/trivy-fs-report.txt"
