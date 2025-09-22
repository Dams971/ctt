# The Tunnel Without Walls - CTF Challenge

## Overview
A memory dump from a connected Linux machine reveals covert network connections, fake services, and unusual redirects. Holmes investigates further to uncover how the attacker is manipulating the entire network!

## Challenge Structure
```
├── challenge/              # Challenge files for participants
│   ├── README.md          # Challenge instructions
│   ├── memory_dump.txt    # Simulated memory dump with processes and network info
│   ├── network_config/    # Network configuration files
│   ├── services/          # Service configurations (including fake services)
│   └── logs/              # System and application logs
├── tools/                 # Analysis tools for solving the challenge
│   ├── analyze.sh         # Memory dump analysis script
│   └── decoder.py         # Base64 decoder utility
└── solution/              # Complete solution and flag
    ├── SOLUTION.md        # Detailed solution walkthrough
    └── flag.txt           # The final flag
```

## Quick Start
1. Read the challenge instructions: `challenge/README.md`
2. Start with the memory dump analysis: `tools/analyze.sh challenge/memory_dump.txt`
3. Use the decoder tool for base64 strings: `python3 tools/decoder.py <string_or_file>`
4. Investigate network configs, services, and logs systematically
5. Piece together the attack scenario to find all flag parts

## Challenge Difficulty
**Intermediate** - Requires basic knowledge of:
- Linux system administration
- Network protocols and tunneling
- Log analysis and forensics
- Base64 encoding/decoding

## Flag Format
`CTF{...}`

Good luck investigating!
