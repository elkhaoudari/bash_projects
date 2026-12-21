#!/usr/bin/env bash
h=${1:?hash}; n=${#h}
case $n in
  32) [[ $h =~ ^[a-f0-9]+$ ]] && echo "MD5 / NTLM (32 hex)";;
  40) echo "SHA-1 (40 hex)";; 64) echo "SHA-256 (64 hex)";; 128) echo "SHA-512 (128 hex)";;
  *) [[ $h == \$2* ]] && echo "bcrypt"; [[ $h == \$6\$* ]] && echo "sha512crypt"; [[ $h == \$1\$* ]] && echo "md5crypt"; ((n!=32&&n!=40&&n!=64&&n!=128)) && [[ ! $h == \$* ]] && echo "Unknown (length $n)";;
esac
