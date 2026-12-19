#!/usr/bin/env bash
host=${1:?host}; port=${2:-443}
echo | openssl s_client -connect "$host:$port" -servername "$host" 2>/dev/null |
  openssl x509 -noout -subject -issuer -dates -ext subjectAltName 2>/dev/null
