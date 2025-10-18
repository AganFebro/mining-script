#!/bin/bash
# Auto setup and run script for Golden Miner GPU miner (with auto-restart)

set -e  # Exit if any command fails during setup

PUBKEY="3iAJv3uTrmjmgD12vkU5GWg6oeusi3rVuTv6ozsKeNowKk1mwToV5pJg9ucDroUvSyHjZoo3MzKnoBzKPUigBHjcyyHSUpmAC9a1TC6Pfm7LHChEve7DGGbNr579GMjGeBc4"
BINARY="golden-miner-pool-prover"
URL="https://github.com/GoldenMinerNetwork/golden-miner-nockchain-gpu-miner/releases/download/v0.1.5/$BINARY"

echo "=== Golden Miner Setup Script ==="

echo "[1/4] Updating system..."
sudo apt update && sudo apt upgrade -y

echo "[2/4] Installing curl..."
sudo apt install -y curl

echo "[3/4] Downloading Golden Miner binary..."
curl -L -o "$BINARY" "$URL"

echo "[4/4] Making binary executable..."
chmod +x "$BINARY"

echo "=== Setup Complete ==="
echo "Starting miner with auto-restart enabled..."
echo "Public key: $PUBKEY"
echo "-----------------------------------"

# Auto-restart loop
while true; do
    echo "Starting Golden Miner..."
    ./"$BINARY" --pubkey="$PUBKEY"

    echo "Miner stopped or crashed. Restarting in 10 seconds..."
    sleep 10
done
