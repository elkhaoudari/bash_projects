# Url Fuzzer

**Day 12/365** · 2026-12-17 · _Offensive / CTF toolkit_

Fuzz a URL where FUZZ is replaced by each wordlist entry.

⚠ **Authorized use only.** Run these against your own machines, lab VMs, or CTF targets you have explicit permission to test (e.g. HTB, TryHackMe, your own saw.quest). Unauthorized scanning or access is illegal.

## Usage

```bash
chmod +x fuzz.sh
./fuzz.sh 'https://t.tld/FUZZ' words.txt
```

## File

- `fuzz.sh`
