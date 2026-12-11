#!/usr/bin/env bash
ping -b -c1 "$(ip route | awk '/default/{print $3; exit}' | sed 's/\.[0-9]*$/.255/')" &>/dev/null
ip neigh | awk '$4!="FAILED" && $1!~/:/ {printf "%-16s %s\n", $1, $5}'
