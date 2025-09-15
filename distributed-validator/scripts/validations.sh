echo "=== Validator Public Key ==="
cat .charon/cluster-lock.json | jq -r '.validators[0].public_key'

echo "=== Network ==="
docker-compose logs charon | grep -i network | head -1

echo "=== Current Queue Info ==="
curl -s https://beaconcha.in/api/v1/validators/queue


# Get your validator public key
VALIDATOR_PUBKEY=$(cat .charon/cluster-lock.json | jq -r '.validators[0].public_key')

# # Check via beacon node API
curl "http://localhost:5051/eth/v1/beacon/states/head/validators/$VALIDATOR_PUBKEY"



# # Check if Teku is synced
curl -s http://localhost:5051/eth/v1/node/syncing | jq

# Check current head slot
curl -s http://localhost:5051/eth/v1/beacon/headers/head | jq '.data.header.message.slot'

# Check node health
curl -s http://localhost:5051/eth/v1/node/health

# Check if the problematic slot exists
curl -s http://localhost:5051/eth/v2/beacon/blocks/1284235

# Check a few slots around it
curl -s http://localhost:5051/eth/v2/beacon/blocks/1284234
curl -s http://localhost:5051/eth/v2/beacon/blocks/1284236