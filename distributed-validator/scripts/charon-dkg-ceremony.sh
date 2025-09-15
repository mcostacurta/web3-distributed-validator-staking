#!/bin/bash
# all operators need to be running the command simultaneously
# Once the creator gives you the cluster-definition.json file and you place it in a .charon subdirectory, run:

docker run --rm -v "$(pwd):/opt/charon" --user $(id -u):$(id -g) obolnetwork/charon:v1.6.0 dkg --publish

# Please make sure to create a backup of your .charon/ folder.