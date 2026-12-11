#!/bin/bash

echo "1. Encrypt File"
echo "2. Decrypt File"

read -p "Enter your choice: " choice

if [ "$choice" -eq 1 ]
then
    read -p "Enter file name: " file

    openssl enc -aes-256-cbc -salt -pbkdf2 \
    -in "$file" -out "$file.enc"

    echo "File encrypted successfully!"

elif [ "$choice" -eq 2 ]
then
    read -p "Enter encrypted file name: " file

    output="${file%.enc}"

    openssl enc -d -aes-256-cbc -pbkdf2 \
    -in "$file" -out "decrypted_$output"

    echo "File decrypted successfully!"

else
    echo "Invalid choice!"
fi
