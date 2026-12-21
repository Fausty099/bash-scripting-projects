#!/bin/bash
TARGET_DIR="${1:-.}"
if [ ! -d "$TARGET_DIR" ]; then
   echo "Error: '$TARGET_DIR' is not a valid directory."
   exit 1
fi
cd "$TARGET_DIR" || exit 1
for file in *; do
   [ -f "$file" ] || continue

   ext="${file##*.}"
   ext="${ext,,}"
   case "$ext" in
      pdf|docx|txt|doc)
         dest="Documents"
         ;;
      jpg|jpeg|png|gif)
         dest="Images"
         ;;
      mp3|wav|flac)
         dest="Audio"
         ;;
      mp4|mov|avi)
         dest="Video"
         ;;
      zip|tar|gz|rar)
         dest="Archives"
         ;;
      *)
         dest="Other"
         ;;
   esac
   mkdir -p "$dest"
   mv "$file" "$dest/"
   echo "Moved: $file -> $dest/"
done
echo  "Done organizing '$TARGET_DIR'."
