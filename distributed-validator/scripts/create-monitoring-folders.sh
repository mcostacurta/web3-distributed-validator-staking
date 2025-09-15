#!/bin/bash
echo "Setting up directory permissions..."

# Create directories
mkdir -p ./prometheus-data ./grafana-data

# Fix Prometheus permissions
sudo chown -R $(id -u):$(id -g) ./prometheus-data
chmod -R 755 ./prometheus-data

# Fix Grafana permissions
sudo chown -R $(id -u):$(id -g) ./grafana-data
chmod -R 755 ./grafana-data

echo "Permissions set successfully!"
