# Authorization Vault 🔐

A containerized Ethereum smart contract project implementing an **off‑chain authorization + on‑chain secure vault** pattern using Hardhat and Docker.
The system allows a trusted signer to authorize withdrawals that can be executed on‑chain exactly once.

---

# ✨ Features

* Off‑chain signed withdrawal authorization
* On‑chain verification using ECDSA
* Replay‑attack protection (one‑time authorization IDs)
* Secure vault holding ETH
* Fully containerized Hardhat environment
* One‑command local blockchain + deployment
* Deployment artifacts persisted outside container

---

# 🧱 Project Architecture

```
User → Signed Authorization → SecureVault → AuthorizationManager → Funds
```

### Contracts

**AuthorizationManager**

* Stores trusted signer
* Verifies signatures
* Prevents replay (authId tracking)

**SecureVault**

* Holds ETH
* Executes withdrawal only if authorization valid
* Calls AuthorizationManager

---

# 📁 Project Structure

```
authorization-vault
│
├─ contracts/
│  ├─ AuthorizationManager.sol
│  └─ SecureVault.sol
│
├─ scripts/
│  └─ deploy.js
│
├─ docker/
│  ├─ Dockerfile
│  └─ entrypoint.sh
│
├─ deployments/        # generated deployment outputs
├─ hardhat.config.js
├─ package.json
├─ docker-compose.yml
└─ README.md
```

---

# ⚙️ Tech Stack

* Solidity 0.8.x
* Hardhat 2.x
* Ethers.js
* OpenZeppelin Contracts
* Docker + Docker Compose
* Alpine Linux (small image)

---

# 🚀 Quick Start (One Command)

## Prerequisites

* Docker Desktop installed
* Docker Compose enabled

---

## Run Entire System

```bash
docker compose up --build
```

This will:

1. Build Hardhat container
2. Start local Ethereum node
3. Deploy contracts automatically
4. Save deployment addresses
5. Keep RPC running

---

# 🌐 RPC Endpoint

```
http://localhost:8545
```

---

# 📦 Deployment Output

Saved automatically to:

```
deployments/addresses.json
```

Example:

```json
{
  "network": {
    "chainId": 31337
  },
  "authorizationManager": "0x...",
  "secureVault": "0x..."
}
```

---

# 🔐 Authorization Flow

1. Backend signs message
2. User submits withdrawal
3. SecureVault verifies via AuthorizationManager
4. Funds transferred
5. Authorization marked consumed

---

# 🐳 Docker Design

### Goals

* Small image size
* Fast rebuild
* Persistent outputs
* Stable container lifecycle

### Key Practices

* Node Alpine base image
* Cached npm install layer
* Bind mount project
* Foreground Hardhat node process

---

# 🧪 Useful Commands

## Stop

```bash
docker compose down
```

## Rebuild clean

```bash
docker compose down -v
docker compose up --build
```

## View logs

```bash
docker compose logs -f
```

---

# 🛡️ Security Notes

* Hardhat accounts are public test keys
* Do NOT use on mainnet
* Authorizations are one‑time use
* Signer must remain trusted

---

# 🎓 Educational Objectives

This project demonstrates:

* Off‑chain signatures in Solidity
* ECDSA verification
* Replay protection design
* Secure ETH vault patterns
* Containerized blockchain dev

---

# 📌 Future Improvements

* ERC20 support
* Expiring authorizations
* Multi‑sig signer
* Frontend UI
* CI testing pipeline

---

# 👨‍💻 Author

Sadanand Kumar
B.Tech — Blockchain & Smart Contract Development

---

# 📜 License

MIT
