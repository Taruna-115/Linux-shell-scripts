#!/bin/bash
# Name : Taruna Tewatia
# Roll no. : 2501730115
# Script 2 name : download_file.sh
# Date : 15 Nov 2025
# Purpose : Automatically download a file from the internet and save it in specific folder.

DOWNLOAD_DIR="$HOME/downloaded_file"        #predefined directory
FILE_URL="https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf"    #file to download

mkdir -p "$DOWNLOAD_DIR"
wget -O "$DOWNLOAD_DIR/downloaded_file.pdf" "$File_URL"

echo "File downloaded successfully to $DOWNLOAD_DIR"

