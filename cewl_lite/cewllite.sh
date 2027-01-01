#!/usr/bin/env bash
url=${1:?url}; min=${2:-5}
curl -sS --max-time 15 "$url" | sed 's/<[^>]*>/ /g' |
  grep -oE '[A-Za-z]{'"$min"',}' | sort -u
