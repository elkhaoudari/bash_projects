#!/usr/bin/env bash
tmpl=${1:?use FUZZ in the URL}; wl=${2:?wordlist}
while read -r w; do [ -z "$w" ] && continue
  code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 8 "${tmpl//FUZZ/$w}")
  ((code!=404)) && echo "  [$code] $w"
done < "$wl"
