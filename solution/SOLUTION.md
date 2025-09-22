# The Tunnel Without Walls - CTF Solution

## Overview
This CTF challenge involves investigating a compromised Linux system with covert network connections, fake services, and unusual redirects. The challenge requires forensic analysis of memory dumps, network configurations, and log files to uncover the complete attack scenario and find the hidden flag.

## Solution Steps

### Step 1: Memory Dump Analysis
Start by analyzing the provided memory dump (`challenge/memory_dump.txt`):

```bash
./tools/analyze.sh challenge/memory_dump.txt
```

Key findings from memory dump:
1. **Suspicious processes:**
   - PID 834: Netcat backdoor listening on port 9999
   - PID 912: Python reverse shell connecting to 192.168.100.200:4444  
   - PID 1023: SSH tunnel using socat on port 22222
   - PID 1145: tunnel_daemon with hidden network interface

2. **Network interfaces:**
   - `hidden0`: 192.168.200.1/24 (covert tunnel interface)
   - `tun0`: 10.8.0.1/24 (VPN tunnel)

3. **Environment variables:**
   - `TUNNEL_KEY=dGVzdF90dW5uZWxfa2V5XzEyMzQ1Njc4OTA=`
   - `HIDDEN_FLAG_PART1=CTF{TUNNEL_WITHOUT`

### Step 2: Decode Base64 Strings
Use the decoder tool to decode base64 encoded data:

```bash
python3 tools/decoder.py "dGVzdF90dW5uZWxfa2V5XzEyMzQ1Njc4OTA="
# Result: test_tunnel_key_1234567890

python3 tools/decoder.py challenge/network_config/tunnel.conf
```

Key decoded strings:
- Tunnel encryption key: `test_tunnel_key_1234567890`
- Flag part 2 from tunnel.conf: `X1dBTExTX0FSRV9O` → `_WALLS_ARE_N`

### Step 3: Analyze Network Configuration
Examine the tunnel configuration files:

1. **tunnel.conf** reveals:
   - Encrypted tunnel to 192.168.200.100
   - DNS redirection for company.com domains
   - Port forwarding through hidden tunnel
   - Second flag part: `_WALLS_ARE_N`

2. **iptables.rules** shows:
   - Traffic redirection rules
   - Hidden backdoor access controls
   - Network address translation for hiding source IPs

### Step 4: Investigate Fake Services
The backup_service.py is actually a data exfiltration tool:

```bash
python3 tools/decoder.py challenge/services/backup_service.py
```

Key findings:
- Listens on port 8888 pretending to be a backup service
- Has hidden "EXFILTRATE" command functionality
- Contains third flag part in base64: `T1RfUkVBTH0=` → `OT_REAL}`

### Step 5: Analyze Log Files
Check the system logs for attack timeline:

1. **syslog** shows:
   - Tunnel daemon startup and connections
   - Reverse shell establishment
   - Data exfiltration activities
   - Service restarts to maintain persistence

2. **nginx_access.log** reveals:
   - Access to hidden admin endpoints
   - Requests with suspicious user agents
   - Final flag request: `/admin?token=FLAG_PART_FINAL`

### Step 6: Reconstruct the Attack
The attack scenario:
1. Attacker established encrypted tunnel using hidden0 interface
2. Created fake backup service for data exfiltration  
3. Set up reverse shell for remote access
4. Used nginx reverse proxy to hide malicious traffic
5. Configured DNS and traffic redirection through iptables
6. Maintained persistence through systemd service

### Step 7: Assemble the Flag
Combining all flag parts found:

- Part 1 (memory dump): `CTF{TUNNEL_WITHOUT`  
- Part 2 (tunnel.conf): `_WALLS_ARE_N`
- Part 3 (backup_service.py): `OT_REAL}`

**Complete Flag: `CTF{TUNNEL_WITHOUT_WALLS_ARE_NOT_REAL}`**

## Technical Summary
The attacker used:
- **Covert tunneling** via hidden0 interface (192.168.200.0/24 network)
- **Traffic redirection** through iptables NAT rules
- **Fake services** (backup_service.py) for data exfiltration
- **Reverse shells** and backdoors for remote access  
- **DNS manipulation** to redirect company.com queries
- **Nginx reverse proxy** to hide malicious traffic patterns

The "tunnel without walls" refers to the fact that the network boundaries were compromised through tunneling and redirection, making the traditional network perimeter security ineffective.

## Flag
**`CTF{TUNNEL_WITHOUT_WALLS_ARE_NOT_REAL}`**