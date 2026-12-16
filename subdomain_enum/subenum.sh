#!/usr/bin/env bash
dom=${1:?domain}; wl=${2:?wordlist}
while read -r sub; do [ -z "$sub" ] && continue
  ip=$(getent ahosts "$sub.$dom" 2>/dev/null | awk '{print $1; exit}')
  [ -n "$ip" ] && echo "  $sub.$dom -> $ip"
done < "$wl"
