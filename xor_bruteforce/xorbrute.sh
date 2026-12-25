#!/usr/bin/env bash
# Input: hex string. Tries every key 0-255, prints mostly-printable results.
hex=${1:?hex string}
for k in $(seq 0 255); do
  out=""; ok=1
  for ((i=0;i<${#hex};i+=2)); do
    b=$((16#${hex:i:2} ^ k)); ((b<32||b>126)) && { ((b!=10&&b!=9)) && ok=0; }
    out+=$(printf "\\$(printf %03o $b)")
  done
  ((ok)) && printf "key=%3d: %s\n" "$k" "$out"
done
