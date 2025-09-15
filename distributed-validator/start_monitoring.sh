#!/bin/bash

NETWORK_NAME="ethereum"

# Check if the network already exists
if [[ -z $(docker network ls --filter name=^${NETWORK_NAME}$ --format="{{.Name}}") ]]; then
  echo "Network '${NETWORK_NAME}' not found. Creating it now..."
  docker network create "${NETWORK_NAME}"
  echo "Network '${NETWORK_NAME}' created."
else
  echo "Network '${NETWORK_NAME}' already exists."
fi

docker compose --profile monitoring up -d