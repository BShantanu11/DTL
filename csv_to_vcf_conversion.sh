#!/bin/bash

# Check if a CSV file is provided
if [ -z "$1" ]
then
    echo "Usage : $0 <contacts.csv>"
    exit 1
fi

CSV_FILE="$1"
VCF_FILE="contacts.vcf"

# Check if the CSV file exists
if [ ! -f "$CSV_FILE" ]
then
    echo "Error : File '$CSV_FILE' not found"
    exit 1
fi

# Remove existing VCF file if it exists
rm -f "$VCF_FILE"

# Read the CSV file line by line
tail -n +2 "$CSV_FILE" | while IFS=, read -r name phone email
do
    echo "BEGIN : VCARD" >> "$VCF_FILE"
    echo "VERSION : 3.0" >> "$VCF_FILE"
    echo "NAME : $name" >> "$VCF_FILE"
    echo "TELEPHONE : $phone" >> "$VCF_FILE"
    echo "EMAIL : $email" >> "$VCF_FILE"
    echo "END : VCARD" >> "$VCF_FILE"
    echo " "
done

echo "Conversion from .csv to .vcf file is completed."
echo "Output file : $VCF_FILE"

