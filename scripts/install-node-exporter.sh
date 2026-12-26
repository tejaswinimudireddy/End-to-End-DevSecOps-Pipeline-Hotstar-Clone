
#!/bin/bash

set -e

VERSION="1.9.1"

echo "Installing Node Exporter..."

# Download Node Exporter
wget "https://github.com/prometheus/node_exporter/releases/download/v${VERSION}/node_exporter-${VERSION}.linux-amd64.tar.gz"

# Extract archive
tar -xzf "node_exporter-${VERSION}.linux-amd64.tar.gz"

# Install binary
sudo install \
  "node_exporter-${VERSION}.linux-amd64/node_exporter" \
  /usr/local/bin/node_exporter

# Create system user
sudo useradd --no-create-home --shell /usr/sbin/nologin node_exporter || true

# Create systemd service
sudo tee /etc/systemd/system/node_exporter.service > /dev/null <<'EOF'
[Unit]
Description=Prometheus Node Exporter
After=network.target

[Service]
User=node_exporter
ExecStart=/usr/local/bin/node_exporter

[Install]
WantedBy=multi-user.target
EOF

# Start service
sudo systemctl daemon-reload
sudo systemctl enable node_exporter
sudo systemctl start node_exporter

# Clean downloaded files
rm -rf "node_exporter-${VERSION}.linux-amd64"*
 
echo "Node Exporter installation completed!"
echo "Metrics endpoint: http://localhost:9100/metrics"
