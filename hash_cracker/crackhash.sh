#!/usr/bin/env bash
# Crack hashes you are authorized to test (CTF, your own data).
algo=${1:?md5|sha1|sha256}; target=${2:?hash}; wl=${3:?wordlist}
case $algo in md5) cmd=md5sum;; sha1) cmd=sha1sum;; sha256) cmd=sha256sum;; *) echo bad algo; exit 1;; esac
while IFS= read -r w; do
  [[ "$(printf '%s' "$w" | $cmd | cut -d' ' -f1)" == "${target,,}" ]] && { echo "[+] Found: $w"; exit 0; }
done < "$wl"
echo "[-] Not found in wordlist"
