#!/bin/bash
# Flag verification script - checks if all flag parts are found correctly

echo "=== Flag Verification ==="
echo

# Part 1: From memory dump environment variables
echo "[+] Checking flag part 1 (memory dump)..."
grep "HIDDEN_FLAG_PART1" challenge/memory_dump.txt | cut -d'=' -f2
echo

# Part 2: From tunnel config (base64 encoded)
echo "[+] Checking flag part 2 (tunnel config)..."
python3 tools/decoder.py "X1dBTExTX0FSRV9O"
echo

# Part 3: From backup service (base64 encoded)  
echo "[+] Checking flag part 3 (backup service)..."
python3 tools/decoder.py "T1RfUkVBTH0="
echo

# Alternative part 3 extraction
echo "[+] Alternative extraction from service file..."
grep -A1 "flag_part3.*=" challenge/services/backup_service.py | grep "base64" | cut -d'"' -f2 | xargs python3 tools/decoder.py
echo

echo "[+] Complete flag should be:"
echo "CTF{TUNNEL_WITHOUT_WALLS_ARE_NOT_REAL}"
echo

echo "[+] Checking solution file..."
cat solution/flag.txt