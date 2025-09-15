#!/bin/bash
echo "Creating shared/jwtsecret.hex..."
# Generate the JWT Token to share on shared folder, to communication between Besu and Teku
# Create directories
mkdir shared
openssl rand -hex 32 > shared/jwtsecret.hex

echo "Done!"



