#!/bin/bash
# setup-permissions.sh

echo "Setting up directory permissions..."

# Create directories
mkdir -p ./besu-data ./teku-data

# Fix Besu permissions
sudo chown -R $(id -u):$(id -g) ./besu-data
chmod -R 755 ./besu-data


echo "Permissions set successfully!"



