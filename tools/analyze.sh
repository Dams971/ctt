#!/bin/bash
# CTF Analysis Tool - Network Forensics Helper
# Usage: ./analyze.sh [memory_dump.txt]

echo "=== The Tunnel Without Walls - Analysis Tool ==="
echo "Forensic Investigation Helper"
echo

if [ "$1" = "" ]; then
    echo "Usage: $0 <memory_dump_file>"
    echo "Example: $0 challenge/memory_dump.txt"
    exit 1
fi

DUMP_FILE="$1"

if [ ! -f "$DUMP_FILE" ]; then
    echo "Error: File $DUMP_FILE not found"
    exit 1
fi

echo "[+] Analyzing suspicious processes..."
echo "Looking for unusual network connections and processes:"
grep -E "(python3.*socket|nc -l|socat|tunnel_daemon)" "$DUMP_FILE"
echo

echo "[+] Checking for reverse shells..."
grep -E "(192\.168\.100\.200:4444|shell|bash)" "$DUMP_FILE"
echo

echo "[+] Examining network tunnels..."
grep -E "(tun[0-9]|hidden[0-9]|tunnel)" "$DUMP_FILE"
echo

echo "[+] Looking for suspicious environment variables..."
grep -E "(TUNNEL_KEY|HIDDEN_FLAG|FLAG)" "$DUMP_FILE"
echo

echo "[+] Analyzing network interfaces..."
grep -A5 -B2 "hidden0:" "$DUMP_FILE"
echo

echo "[+] Checking routing table for unusual routes..."
grep -E "(192\.168\.200|10\.10\.10)" "$DUMP_FILE"
echo

echo "=== Analysis Complete ==="
echo "Check the configuration files in network_config/ and services/"
echo "Look for encoded strings and hidden flags in the logs/"