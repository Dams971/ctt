# The Tunnel Without Walls - CTF Challenge

## Challenge Description
A memory dump from a connected Linux machine reveals covert network connections, fake services, and unusual redirects. Holmes investigates further to uncover how the attacker is manipulating the entire network!

## Scenario
You are a forensic investigator who has been given a memory dump and network configuration files from a compromised Linux system. The system appears to be running legitimate services, but there are signs of covert network manipulation and tunneling activities.

## Objective
Analyze the provided files to discover:
1. The covert network connections being established
2. How fake services are being used to hide malicious activity  
3. The redirect mechanisms being employed
4. The final flag hidden in the network manipulation scheme

## Files Provided
- `memory_dump.txt` - Simulated memory dump with process and network information
- `network_config/` - Network configuration files
- `services/` - Service configuration files
- `logs/` - System and network logs

## Instructions
1. Analyze the memory dump for suspicious processes and network connections
2. Examine network configurations for unusual tunneling or redirection rules
3. Investigate service configurations for fake or manipulated services
4. Follow the trail of network manipulation to find the hidden flag

## Hints
- Look for processes that don't belong
- Check for unusual network interfaces or tunnels
- Examine port forwarding and redirection rules
- Pay attention to DNS configurations and routing tables

Good luck, detective!