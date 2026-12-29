#!/usr/bin/env bash
f=${1:?file}
echo "== file =="; file "$f"
echo "== interesting strings =="; strings -n6 "$f" | grep -aiE 'flag|pass|http|key|secret' | head
command -v exiftool >/dev/null && { echo "== exif =="; exiftool "$f" | head -20; }
command -v binwalk >/dev/null && { echo "== binwalk =="; binwalk "$f" | head -20; }
