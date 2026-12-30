#!/usr/bin/env bash
f=${1:?file}
echo "== URLs =="; grep -aoE 'https?://[^ "'"'"'<>]+' "$f" | sort -u
echo "== Emails =="; grep -aoE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' "$f" | sort -u
echo "== base64-ish =="; grep -aoE '[A-Za-z0-9+/]{20,}={0,2}' "$f" | sort -u | head
