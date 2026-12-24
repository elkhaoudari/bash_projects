#!/usr/bin/env bash
c="$*"
for k in {1..25}; do
  a=abcdefghijklmnopqrstuvwxyz; r="${a:k}${a:0:k}"; A=${a^^}; R="${r^^}"
  printf "%2d: %s\n" "$k" "$(echo "$c" | tr "$a$A" "$r$R")"
done
