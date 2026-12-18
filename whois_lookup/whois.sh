#!/usr/bin/env bash
command -v whois >/dev/null || { echo "Install the 'whois' package first"; exit 1; }
whois "${1:?domain}" | grep -iE 'registrar:|creation date|expir|name server' | sort -u
