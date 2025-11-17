#!/bin/bash

# Usage: ./decrypt.sh <encryptedfile> <password>
# Output: <encryptedfile>.dec

if [ $# -ne 2 ]; then
    echo "Usage: $0 <file.enc> <password>"
    exit 1
fi

input="$1"
password="$2"
output="${input}.dec"

i=0
pwlen=${#password}

> "$output"

while read -r -n3 block; do
    [ -z "$block" ] && continue
    pwascii=$(printf "%d" "'${password:$((i % pwlen)):1}")
    charcode=$(( block ^ pwascii ))
    printf "\\$(printf '%03o' "$charcode")" >> "$output"
    i=$((i + 1))
done < "$input"

echo "Decrypted to: $output"
