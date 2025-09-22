#!/usr/bin/env python3
"""
Base64 Decoder Tool for CTF Analysis
Helps decode base64 encoded strings found in configuration files
"""

import base64
import sys
import re

def decode_base64(encoded_string):
    """Decode a base64 encoded string"""
    try:
        decoded = base64.b64decode(encoded_string).decode('utf-8')
        return decoded
    except Exception as e:
        return f"Error decoding: {e}"

def find_and_decode_base64(text):
    """Find and decode all base64 strings in text"""
    # Pattern for base64 strings (at least 8 characters)
    base64_pattern = r'[A-Za-z0-9+/]{8,}={0,2}'
    
    matches = re.findall(base64_pattern, text)
    results = []
    
    for match in matches:
        decoded = decode_base64(match)
        if "Error" not in decoded and decoded.isprintable():
            results.append((match, decoded))
    
    return results

def main():
    if len(sys.argv) < 2:
        print("Usage: python3 decoder.py <encoded_string_or_file>")
        print("Examples:")
        print("  python3 decoder.py 'dGVzdF90dW5uZWxfa2V5XzEyMzQ1Njc4OTA='")
        print("  python3 decoder.py challenge/network_config/tunnel.conf")
        return
    
    input_arg = sys.argv[1]
    
    # Check if it's a file
    try:
        with open(input_arg, 'r') as f:
            content = f.read()
            print(f"Analyzing file: {input_arg}")
            print("=" * 50)
            
            base64_strings = find_and_decode_base64(content)
            
            if base64_strings:
                print("Found encoded strings:")
                for encoded, decoded in base64_strings:
                    print(f"Encoded:  {encoded}")
                    print(f"Decoded:  {decoded}")
                    print("-" * 30)
            else:
                print("No valid base64 strings found in file")
                
    except FileNotFoundError:
        # Treat as direct base64 string
        print(f"Decoding string: {input_arg}")
        decoded = decode_base64(input_arg)
        print(f"Result: {decoded}")

if __name__ == "__main__":
    main()