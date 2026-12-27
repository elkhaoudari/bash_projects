#!/usr/bin/env bash
IFS='.' read -r h p _ <<< "${1:?jwt}"
pad(){ local s=$1; while (( ${#s} % 4 )); do s+=; done; echo "$s" | tr '_-' '/+'; }
echo "Header:";  pad "$h" | base64 -d 2>/dev/null; echo
echo "Payload:"; pad "$p" | base64 -d 2>/dev/null; echo
