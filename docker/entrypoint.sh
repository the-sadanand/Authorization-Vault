#!/usr/bin/env bash
set -e

echo "Starting Hardhat node..."

# Start node in background
npx hardhat node --hostname 0.0.0.0 &
NODE_PID=$!

# Wait until RPC ready
echo "Waiting for RPC..."
until nc -z localhost 8545; do
  sleep 1
done

echo "Deploying contracts..."
npx hardhat run scripts/deploy.js --network localhost

echo "Deployment finished ✔"
echo "Node running. Container ready."

# Keep container alive by attaching to node process
wait $NODE_PID