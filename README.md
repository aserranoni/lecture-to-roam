# YouTube to Org-Roam Converter

A CLI tool that converts YouTube video lectures into structured org-roam notes using AI-powered content extraction.

## Features

- Extract transcripts from YouTube videos
- Process content using Fabric AI's `extract_wisdom` pattern
- Generate org-roam compatible notes with proper metadata
- Batch process entire playlists
- Configurable AI processing patterns
- Automatic file naming and organization

## Prerequisites

Before using this tool, you need to install and configure the following dependencies:

### Required Tools

1. **Fabric AI Framework**
   ```bash
   # Install fabric
   pip install fabric-ai
   
   # Configure with your AI provider (OpenAI, Claude, etc.)
   fabric --setup
   ```

2. **Additional Tools**
   ```bash
   # On macOS with Homebrew
   brew install jq pandoc
   
   # On Ubuntu/Debian
   sudo apt-get install jq pandoc
   ```

3. **Org-roam Directory**
   ```bash
   # Create your org-roam directory if it doesn't exist
   mkdir -p ~/org-roam/lectures
   ```

## Installation

1. Clone or download this repository:
   ```bash
   git clone <repository-url>
   cd youtube-to-roam
   ```

2. Make scripts executable:
   ```bash
   chmod +x youtube-to-roam.sh batch.sh
   ```

3. Verify dependencies:
   ```bash
   # Check if all required tools are available
   which yt fabric jq pandoc
   ```

## Usage

### Single Video Processing

Process a single YouTube video:

```bash
./youtube-to-roam.sh "https://www.youtube.com/watch?v=VIDEO_ID"
```

Use a specific fabric pattern:

```bash
./youtube-to-roam.sh "https://www.youtube.com/watch?v=VIDEO_ID" "summarize"
```

### Batch Processing

Process an entire YouTube playlist:

```bash
./batch.sh "https://www.youtube.com/playlist?list=PLAYLIST_ID"
```

Control parallel processing (default is 3 concurrent videos):

```bash
./batch.sh "https://www.youtube.com/playlist?list=PLAYLIST_ID" 5
```

## Configuration

### Environment Variables

Set these environment variables to customize behavior:

```bash
# Change the fabric pattern (default: extract_wisdom)
export FABRIC_PATTERN="summarize"

# Change output directory (default: $HOME/org-roam/lectures)
export ORG_ROAM_DIR="/path/to/your/notes"
```

### Available Fabric Patterns

- `extract_wisdom` (default) - Extracts insights, ideas, and key takeaways
- `summarize` - Creates concise summaries
- `create_summary` - Alternative summarization approach
- `extract_insights` - Focuses on actionable insights

## Output Format

Generated org files include:

```org
#+TITLE: Video Title
#+DATE: 2025-01-21
#+ROAM_TAGS: lecture youtube
#+SOURCE: https://www.youtube.com/watch?v=VIDEO_ID
#+FABRIC_PATTERN: extract_wisdom

# SUMMARY
Brief summary of the content...

# IDEAS
- Key idea 1
- Key idea 2
...

# INSIGHTS
- Important insight 1
- Important insight 2
...

# REFERENCES
- Book/tool/resource mentioned
...

# ONE-SENTENCE TAKEAWAY
The most important essence of the content.
```

## File Organization

Files are automatically named using the pattern:
```
YYYY-MM-DD-sanitized-title-VIDEO_ID.org
```

For example:
```
2025-01-21-introduction-to-machine-learning-dQw4w9WgXcQ.org
```

## Troubleshooting

### Common Issues

**"yt command not found"**
- Ensure fabric is properly installed: `pip install fabric-ai`
- The `yt` command is part of the fabric ecosystem

**"No transcript available"**
- Some videos don't have transcripts or captions
- Try videos with auto-generated captions or manual transcripts

**"Permission denied"**
- Make sure scripts are executable: `chmod +x *.sh`
- Check that output directory is writable

**"Fabric pattern not found"**
- List available patterns: `fabric --list`
- Use default pattern by omitting the second parameter

**"API rate limits or costs"**
- Fabric uses your configured AI provider's API
- Monitor usage in your AI provider's dashboard
- Consider using batch processing during off-peak hours

### Debugging

Enable verbose output:
```bash
bash -x ./youtube-to-roam.sh "VIDEO_URL"
```

Check temporary files:
```bash
# If script fails, check for temp_output.md in current directory
ls -la temp_output.md
```

## Contributing

This is a personal tool, but feel free to:
- Report issues
- Suggest improvements
- Share your fabric patterns
- Submit pull requests

## License

MIT License - feel free to use and modify for your needs.

## Acknowledgments

- [Fabric AI](https://github.com/danielmiessler/fabric) - The core AI processing framework
- [Org-roam](https://www.orgroam.com/) - The knowledge management system
- [Pandoc](https://pandoc.org/) - Universal document converter