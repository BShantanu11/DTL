#!/bin/bash

# Check if a directory is provided
if [ -z "$1" ]
then
    echo "Usage: $0 <directory>"
    exit 1
fi

DIR="$1"

# Check if the directory exists
if [ ! -d "$DIR" ]
then
    echo "Error: Directory '$DIR' not found!"
    exit 1
fi


find "$DIR" -type f -exec du -b {} + | sort -n | awk '{print $2, $1}'

