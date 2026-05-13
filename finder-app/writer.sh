#!/bin/sh

writefile=$1
writestr=$2

if [ $# -ne 2 ]; then
    echo "Error: two arguments required"
    exit 1
fi

mkdir -p "$(dirname "$writefile")"

if ! echo "$writestr" > "$writefile"; then
    echo "Error: could not create file"
    exit 1
fi
