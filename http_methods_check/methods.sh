#!/usr/bin/env bash
curl -sS -X OPTIONS -D - -o /dev/null --max-time 10 "${1:?url}" | grep -i '^allow:' || echo "No Allow header returned"
