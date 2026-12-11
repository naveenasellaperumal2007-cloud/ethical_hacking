#!/bin/bash

echo "===== FILE DOWNLOADER ====="

read -p "Enter file URL: " url

if command -v wget >/dev/null 2>&1
then
    wget "$url"

elif command -v curl >/dev/null 2>&1
then
    curl -O "$url"

else
    echo "Please install wget or curl!"
fi

echo "Download process completed!"
