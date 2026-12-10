#!/usr/bin/env bash
host=${1:?host}; port=${2:?port}
exec 3<>/dev/tcp/"$host"/"$port" || { echo "Cannot connect"; exit 1; }
printf 'HEAD / HTTP/1.0\r\n\r\n' >&3
timeout 3 cat <&3 | head -20
exec 3<&-; exec 3>&-
