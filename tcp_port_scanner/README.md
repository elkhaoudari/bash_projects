# Tcp Port Scanner

**Day 3/365** · 2026-12-08 · _Offensive / CTF toolkit_

Pure-bash TCP port scanner using /dev/tcp (no nmap needed).

⚠ **Authorized use only.** Run these against your own machines, lab VMs, or CTF targets you have explicit permission to test (e.g. HTB, TryHackMe, your own saw.quest). Unauthorized scanning or access is illegal.

## Usage

```bash
chmod +x portscan.sh
./portscan.sh 10.10.10.5 1 1024
```

## File

- `portscan.sh`
