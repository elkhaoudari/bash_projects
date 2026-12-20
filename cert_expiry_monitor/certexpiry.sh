#!/usr/bin/env bash
days=${1:-30}; shift
for host in "$@"; do
  exp=$(echo | openssl s_client -connect "$host:443" -servername "$host" 2>/dev/null | openssl x509 -noout -enddate 2>/dev/null | cut -d= -f2)
  [ -z "$exp" ] && { echo "  $host: no cert"; continue; }
  left=$(( ($(date -d "$exp" +%s) - $(date +%s)) / 86400 ))
  ((left<days)) && echo "  ⚠ $host expires in $left days ($exp)" || echo "  ✔ $host ok ($left days)"
done
