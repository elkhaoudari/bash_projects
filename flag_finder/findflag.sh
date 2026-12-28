#!/usr/bin/env bash
dir=${1:-.}; pat=${2:-'flag\{[^}]*\}'}
grep -raniE "$pat" "$dir" 2>/dev/null
