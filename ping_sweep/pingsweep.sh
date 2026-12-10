#!/usr/bin/env bash
net=${1:?usage: pingsweep.sh 192.168.1}
echo "Sweeping $net.0/24 ..."
for i in $(seq 1 254); do
  ( ping -c1 -W1 "$net.$i" &>/dev/null && echo "  $net.$i is up" ) &
done; wait
echo "Done."
