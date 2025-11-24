#!/bin/bash

# Check if a filename is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <compressed-file>"
    exit 1
fi

FILE="$1"

# Check if the file exists
if [ ! -f "$FILE" ]; then
    echo "Error : File '$FILE' not found"
    exit 1
fi

# Extract based on file extension
case "$FILE" in
    *.tar.bz2)   
	tar xvjf "$FILE" 
	;;
    *.tar.gz)    
	tar xvzf "$FILE" 
	;;
    *.tar.xz)    
	tar xvJf "$FILE" 
	;;
    *.bz2)       
	bunzip2 "$FILE"
	;;
    *.rar)       
	unrar x "$FILE"
	;;
    *.gz)       
    	gunzip "$FILE"
    	;;
    *.tar)       
	tar xvf "$FILE"
	;;
    *.tbz2)      
    	tar xvjf "$FILE"
    	;;
    *.tgz)       
    	tar xvzf "$FILE"
    	;;
    *.zip)       
    	unzip "$FILE"
    	;;
    *.Z)         
    	uncompress "$FILE"
    	;;
    *.7z)        
    	7z x "$FILE"
    	;;
    *)           
    	echo "Error: '$FILE' has an unknown compression format."
    	exit 1
    	;;
esac

echo "Extraction of a given file completed."

