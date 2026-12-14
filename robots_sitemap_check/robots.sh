#!/usr/bin/env bash
b=${1%/}; echo "== robots.txt =="; curl -sS --max-time 10 "$b/robots.txt" | head -40
echo "== sitemap.xml =="; curl -sS --max-time 10 "$b/sitemap.xml" | grep -oE '<loc>[^<]+' | sed 's/<loc>//' | head -40
