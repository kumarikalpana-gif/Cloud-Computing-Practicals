
#!/bin/bash

# Check that credentials are configured
if [ -z "$TTS_API_KEY" ] || [ -z "$TTS_URL" ]; then
    echo "Please configure TTS_API_KEY and TTS_URL."
    exit 1
fi

# Text to be converted into speech
TEXT='Welcome to our world! We are so thrilled to finally have you here with us. Whether we are sharing quiet everyday moments, chasing new adventures, or just laughing over nothing at all, life already feels brighter with you in it. Make yourself right at home—we can’t wait to build amazing memories together.'

# Send request to IBM Cloud Text-to-Speech
curl -X POST \
  -u "apikey:${TTS_API_KEY}" \
  --header "Content-Type: application/json" \
  --header "Accept: audio/wav" \
  --data "{\"text\":\"${TEXT}\"}" \
  --output text2speech.wav \
  "$TTS_URL"

echo "Text-to-Speech request completed."
