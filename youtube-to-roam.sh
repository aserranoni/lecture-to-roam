#!/bin/bash

set -euo pipefail

FABRIC_PATTERN="${FABRIC_PATTERN:-extract_wisdom}"
ORG_ROAM_DIR="${ORG_ROAM_DIR:-$HOME/org-roam/lectures}"

process_youtube_lecture() {
    local url="$1"
    local pattern="${2:-$FABRIC_PATTERN}"

    # Extract metadata
    local metadata=$(yt --metadata "$url")
    local title=$(echo "$metadata" | jq -r '.title')
    local video_id=$(echo "$metadata" | jq -r '.id')

    # Generate filename
    local date_stamp=$(date +%Y-%m-%d)
    local safe_title=$(echo "$title" | tr '[:upper:]' '[:lower:]' | tr -cd '[:alnum:]_-' | cut -c1-50)
    local filename="${date_stamp}-${safe_title}-${video_id}.org"

    # Process with fabric
    yt --transcript "$url" | fabric-ai --pattern "$pattern" >temp_output.md

    # Convert to org-mode with metadata
    {
        echo "#+TITLE: $title"
        echo "#+DATE: $date_stamp"
        echo "#+ROAM_TAGS: lecture youtube"
        echo "#+SOURCE: $url"
        echo "#+FABRIC_PATTERN: $pattern"
        echo ""
        pandoc -f markdown -t org temp_output.md
    } >"$ORG_ROAM_DIR/$filename"

    # Cleanup
    rm -f temp_output.md

    echo "✓ Processed: $ORG_ROAM_DIR/$filename"
}

# Execute with URL from command line
process_youtube_lecture "$1" "${2:-}"
