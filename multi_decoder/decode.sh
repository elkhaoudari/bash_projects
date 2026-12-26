#!/usr/bin/env bash
s="$*"
echo "base64: $(echo "$s" | base64 -d 2>/dev/null)"
echo "base32: $(echo "$s" | base32 -d 2>/dev/null)"
echo "hex   : $(echo "$s" | xxd -r -p 2>/dev/null)"
echo "rot13 : $(echo "$s" | tr 'A-Za-z' 'N-ZA-Mn-za-m')"
