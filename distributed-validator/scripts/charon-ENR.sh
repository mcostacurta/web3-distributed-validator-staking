#!/bin/bash
mkdir .charon

#create enr - Create an Ethereum Node Record (ENR) private key to identify this charon client
mkdir .charon
docker run --rm -v "$(pwd):/opt/charon" --user $(id -u):$(id -g) obolnetwork/charon:v1.6.0 create enr

# Created ENR private key: .charon/charon-enr-private-key
# enr:-HW4QDMxw78wL0Z_vmEORofBhCYNlqAKPu8UYWSxPtVjSP-LH6Az17MrV3AiqLAOmnTwxkEjcdJ099rAuNDFsq_3U4yAgmlkgnY0iXNlY3AyNTZrMaEDkTTOmQIFlzL6peebU3Pa6_PEDHl-g3lJRTvHt5vq0E8

# .charon/charon-enr-private-key - If you lose this file you won't be able to take part in the DKG ceremony nor start the DV cluster successfully.