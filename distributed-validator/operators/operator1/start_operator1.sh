#!/bin/bash

NETWORK_NAME="ethereum"
CLEAN_ARG="clean"

# Check if the network already exists
if [[ -z $(docker network ls --filter name=^${NETWORK_NAME}$ --format="{{.Name}}") ]]; then
  echo "Network '${NETWORK_NAME}' not found. Creating it now..."
  docker network create "${NETWORK_NAME}"
  echo "Network '${NETWORK_NAME}' created."
else
  echo "Network '${NETWORK_NAME}' already exists."
fi

# Check if the first parameter is "clean"
if [[ "$1" == "$CLEAN_ARG" ]]; then
  echo "Running cleanup scripts..."
  ../../scripts/clean-data.sh
  ../../scripts/create-besu-teku-data-folders.sh
  ../../scripts/create-jwt-token.sh
fi

docker compose --project-directory . --profile op1 --env-file .env.op1 -f ../../docker-compose.yml -f ../../docker-compose.override.yml up