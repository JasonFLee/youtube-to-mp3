#!/bin/bash
# YouTube to MP3 Downloader
# Usage: ./download_mp3.sh <youtube_url>

URL="$1"
OUTPUT_DIR="./downloads"

mkdir -p "$OUTPUT_DIR"

if [ -z "$URL" ]; then
  echo "Usage: ./download_mp3.sh <youtube_url>"
  exit 1
fi

echo "Downloading as MP3..."
yt-dlp -x --audio-format mp3 --audio-quality 0 -o "$OUTPUT_DIR/%(title)s.%(ext)s" "$URL"
echo "Done! Saved to $OUTPUT_DIR/"
