#!/usr/bin/env bash
set -e

echo "Starting Hardhat node..."
npx hardhat node &
NODE_PID=$!

# Wait for RPC
echo "Waiting for node..."
until nc -z localhost 8545; do
  sleep 1
done

echo "Deploying contracts..."
npx hardhat run scripts/deploy.js --network localhost

echo "Contracts deployed ✔"
echo "Container ready."

wait $NODE_PID