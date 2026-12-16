
#!/bin/bash

# Check credentials
if [ -z "$STT_API_KEY" ] || [ -z "$STT_URL" ]; then
    echo "Please configure STT_API_KEY and STT_URL."
    exit 1
fi

# Audio file location
AUDIO_FILE="input/audio-file.flac"

# Check whether audio file exists
if [ ! -f "$AUDIO_FILE" ]; then
    echo "Audio file not found: $AUDIO_FILE"
    exit 1
fi

# Send audio to IBM Cloud Speech-to-Text
curl -X POST \
  -u "apikey:${STT_API_KEY}" \
  --header "Content-Type: audio/flac" \
  --data-binary @"$AUDIO_FILE" \
  "$STT_URL"

echo ""
echo "Speech-to-Text request completed."
