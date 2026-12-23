#!/usr/bin/env bash
zip=${1:?zipfile}; wl=${2:?wordlist}
command -v unzip >/dev/null || { echo "need unzip"; exit 1; }
while IFS= read -r pw; do
  if unzip -o -P "$pw" "$zip" -d /tmp/ziptest_$$ &>/dev/null; then echo "[+] Password: $pw"; rm -rf /tmp/ziptest_$$; exit 0; fi
done < "$wl"
rm -rf /tmp/ziptest_$$; echo "[-] Not found"
