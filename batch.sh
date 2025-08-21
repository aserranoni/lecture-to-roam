#!/bin/bash
# Process multiple videos in parallel

PLAYLIST_URL="$1"
MAX_PARALLEL="${2:-3}"

# Extract all video URLs from playlist using yt-dlp
yt-dlp --flat-playlist --get-url "$PLAYLIST_URL" >video_urls.txt

# Process in parallel with controlled concurrency
cat video_urls.txt | xargs -P "$MAX_PARALLEL" -I {} bash youtube-to-roam.sh "{}"

# Cleanup
rm video_urls.txt
