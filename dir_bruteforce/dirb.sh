#!/usr/bin/env bash
base=${1%/}; wl=${2:?wordlist}
while read -r path; do [ -z "$path" ] && continue
  code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 8 "$base/$path")
  [[ $code =~ ^(200|204|301|302|307|401|403)$ ]] && echo "  [$code] /$path"
done < "$wl"
