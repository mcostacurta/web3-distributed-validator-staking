# Besu + Teku + Obol: A Distributed Validator Guide ✨

This guide explains how to set up a distributed validator using Besu, Teku, and Obol for Ethereum network participation.

## Overview

This project demonstrates how to deploy a distributed validator setup that enhances Ethereum validator resilience and decentralization. By using Distributed Validator Technology (DVT), multiple operators can collaboratively run validators, reducing single points of failure and improving network security.

## Tech Stack 🛠️

### Core Components

- **Besu**: An open-source Ethereum execution client written in Java that runs on both public and private networks
- **Teku**: An open-source Ethereum consensus client also written in Java  
- **Obol**: A Distributed Validator Technology (DVT) that enables a cluster of nodes to run one or more Ethereum validators collaboratively

### Supporting Technologies

- Docker & Docker Compose
- OpenSSL for JWT generation
- Ethereum testnet infrastructure

## Architecture 🔗

The distributed validator architecture consists of multiple operators running synchronized instances of:

1. **Execution Layer** (Besu) - Processes transactions and maintains state
2. **Consensus Layer** (Teku) - Handles proof-of-stake consensus and block proposals  
3. **DVT Layer** (Obol) - Coordinates distributed validator operations across operators

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Operator 1    │    │   Operator 2    │    │   Operator 3    │
│                 │    │                 │    │                 │
│ ┌─────────────┐ │    │ ┌─────────────┐ │    │ ┌─────────────┐ │
│ │Teku         │ │    │ │Teku         │ │    │ │Teku         │ │
│ │Validator    │ │    │ │Validator    │ │    │ │Validator    │ │
│ └─────────────┘ │    │ └─────────────┘ │    │ └─────────────┘ │
│        │        │    │        │        │    │        │        │
│ ┌─────────────┐ │    │ ┌─────────────┐ │    │ ┌─────────────┐ │
│ │Obol Charon  │ │    │ │Obol Charon  │ │    │ │Obol Charon  │ │
│ │(DV Node)    │◄┼────┼►│(DV Node)    │◄┼────┼►│(DV Node)    │ │
│ └─────────────┘ │    │ └─────────────┘ │    │ └─────────────┘ │
│        │        │    │        │        │    │        │        │
│ ┌─────────────┐ │    │ ┌─────────────┐ │    │ ┌─────────────┐ │
│ │Teku Beacon  │ │    │ │Teku Beacon  │ │    │ │Teku Beacon  │ │
│ │Node         │ │    │ │Node         │ │    │ │Node         │ │
│ └─────────────┘ │    │ └─────────────┘ │    │ └─────────────┘ │
│        │        │    │        │        │    │        │        │
│ ┌─────────────┐ │    │ ┌─────────────┐ │    │ ┌─────────────┐ │
│ │Besu         │ │    │ │Besu         │ │    │ │Besu         │ │
│ │Execution    │ │    │ │Execution    │ │    │ │Execution    │ │
│ └─────────────┘ │    │ └─────────────┘ │    │ └─────────────┘ │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

This diagram shows how each operator runs the complete stack while the Obol Charon nodes coordinate across operators to manage the distributed validator collectively.

## Prerequisites

Before starting, ensure you have:

- Docker and Docker Compose installed
- Git for repository cloning
- OpenSSL for JWT token generation
- Basic understanding of Ethereum validator operations
- Access to testnet ETH (32 ETH for validator deposit) - Using HOODI on that sample

## Setup Guide 🚀

### 1. Create a JWT Token 🔐

JWT (JSON Web Token) enables secure communication between Besu and Teku clients.

**Clone the project:**
```bash
git clone https://github.com/mcostacurta/web3-distributed-validator-staking
```

**Navigate to operator directory:**
```bash
cd distributed-validator/operators/operator1
```

**Generate JWT secret:**
```bash
mkdir shared
openssl rand -hex 32 > shared/jwtsecret.hex
```

This creates a `jwtsecret.hex` file in the shared directory for client authentication.

### 2. Configure Obol DVT 🔑

#### Generate Your ENR (Ethereum Node Record)

Each operator node requires a unique identifier:

```bash
docker run --rm -v "$(pwd):/opt/charon" --user $(id -u):$(id -g) obolnetwork/charon:v1.6.0 create enr
```

#### Create a Cluster

You have two options for cluster management:

**Option A: Launchpad UI (Recommended)**
- [Obol Hoodi Launchpad](https://hoodi.ethpandaops.io/)
- [Ethereum Hoodi Launchpad](https://hoodi.ethpandaops.io/)

**Option B: CLI Method**
Use Obol CLI commands for advanced users (https://docs.obol.org/learn/charon/charon-cli-reference)

**Very useful tutorial video about how to do it using UI**: [Watch setup walkthrough](https://www.youtube.com/watch?v=JhNqvM_zXJs)

#### Generated Files

The cluster creation process produces two essential files:

- **`cluster-definition.json`**: Contains cluster configuration and operator information
- **`deposit-data.json`**: Contains validator deposit data for the required 32 ETH stake

### 3. Start the Operator ▶️

#### Method 1: Docker Compose

From the operator directory:

```bash
docker compose --project-directory . \
  --profile op1 \
  --env-file .env.op1 \
  -f ../../docker-compose.yml \
  -f ../../docker-compose.override.yml \
  up
```

#### Method 2: Convenience Script

```bash
./start_operator1.sh
```

## Configuration

### Environment Files

The setup uses environment-specific configuration files:
- `.env.op1` - Operator 1 specific settings

## Testnet Network Information

This guide uses the **HOODIE testnet** for demonstration:

- **Network Info**: [https://hoodi.ethpandaops.io/](https://hoodi.ethpandaops.io/)
- **Faucet**: [https://hoodi-faucet.pk910.de/](https://hoodi-faucet.pk910.de/) (Get 32 ETH for testing)

### Logs and Monitoring

Monitor component logs using:
```bash
docker compose logs -f [service-name]
```

## Additional Resources

- [Besu Documentation](https://besu.hyperledger.org/)
- [Teku Documentation](https://docs.teku.consensys.net/)
- [Obol Network Documentation](https://docs.obol.tech/)
- [Ethereum Validator Guide](https://ethereum.org/en/staking/)


## Security Considerations

- **Private Keys**: Never share validator private keys
- **Network Security**: Use secure communication channels
- **Backup Strategy**: Maintain proper backups of configuration files
- **Monitoring**: Implement comprehensive monitoring for all components
- **Only for tests**: It was not create to be used on PROD, requires many updates to be secure for prod environment.

---

**⚠️ Important**: Again this setup is designed for testnet use. For mainnet deployment, ensure thorough testing and security reviews of all configurations.