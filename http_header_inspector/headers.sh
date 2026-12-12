#!/usr/bin/env bash
u=${1:?url}; h=$(curl -sS -D - -o /dev/null --max-time 10 "$u")
echo "$h" | head -1
for sec in Strict-Transport-Security Content-Security-Policy X-Frame-Options X-Content-Type-Options Referrer-Policy; do
  echo "$h" | grep -qi "^$sec:" && echo "  [+] $sec present" || echo "  [-] $sec MISSING"
done
