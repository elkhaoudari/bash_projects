#!/usr/bin/env bash
years=(2023 2024 2025 2026); syms=('!' '@' '#' '123' '1')
for w in "$@"; do
  echo "$w"; echo "${w^}"; echo "${w^^}"
  for s in "${syms[@]}"; do echo "$w$s"; echo "${w^}$s"; done
  for y in "${years[@]}"; do echo "$w$y"; echo "${w^}$y"; done
done | sort -u
