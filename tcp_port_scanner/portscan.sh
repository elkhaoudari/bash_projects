#!/usr/bin/env bash
# TCP connect scan with bash built-ins. Authorized targets only.
host=${1:?usage: portscan.sh HOST [start] [end]}; start=${2:-1}; end=${3:-1024}
echo "Scanning $host ports $start-$end ..."
for ((p=start;p<=end;p++)); do
  (echo >/dev/tcp/"$host"/"$p") &>/dev/null && echo "  $p/tcp open"
done
echo "Done."
