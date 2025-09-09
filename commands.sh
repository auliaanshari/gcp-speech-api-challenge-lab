#!/bin/bash

echo "--- Task 1: API-Key ---"
API_KEY="AIzaSyC9q0AaiXnXxTiGTkbTC75DURwGM4NQxpc"

echo "--- Task 2: Text-to-Speech ---"
curl -X POST \
-H "Content-Type: application/json" \
-d @synthesize-text.json \
"https://texttospeech.googleapis.com/v1/text:synthesize?key=${API_KEY}" \
> synthesize-text.txt

echo "--- Task 3: Speech-to-Text ---"
curl -s -X POST \
-H "Content-Type: application/json" \
--data-binary @speech_request.json \
"https://speech.googleapis.com/v1/speech:recognize?key=${API_KEY}" \
> speech_response_fr.json

echo "--- Task 4: Translate Text ---"
curl -s -X POST -H "Content-Type: application/json" --data '{"q": "これは日本語です。", "target": "en"}' "https://translation.googleapis.com/language/translate/v2?key=${API_KEY}" > translated_response.txt

echo "--- Task 5: Detect Language ---"
curl -s -X POST -H "Content-Type: application/json" --data '{"q": "Este%é%japonês."}' "https://translation.googleapis.com/v2/detect?key=${API_KEY}" > detection_response.txt
