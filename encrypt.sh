// encrypt
#!/bin/bash

# Usage: ./encrypt.sh <inputfile> <password>
# Output: <inputfile>.enc

if [ $# -ne 2 ]; then
    echo "Usage: $0 <file> <password>"
    exit 1
fi

input="$1"
password="$2"
output="${input}.enc"

i=0
pwlen=${#password}

> "$output"

while IFS= read -r -n1 char; do
    ascii=$(printf "%d" "'$char")
    pwchar=${password:$((i % pwlen)):1}
    pwascii=$(printf "%d" "'$pwchar")
    xor=$(( ascii ^ pwascii ))
    printf "%03d" "$xor" >> "$output"
    i=$((i + 1))
done < "$input"

echo "Encrypted to: $output"
