#!/usr/bin/env bash

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <file>"
  exit 1
fi

file="$1"

if [[ ! -f "$file" ]]; then
  echo "Error: '$file' is not a valid file"
  exit 1
fi

if [[ ! -r "$file" ]]; then
  echo "Error: '$file' is not readable"
  exit 1
fi

grep -oP 'PAN:\s*\K[0-9]{13,19}(?![0-9])' "$file" | sort -u
