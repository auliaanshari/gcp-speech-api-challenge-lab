# Google Cloud Speech API Challenge Lab (ARC132)

This repository contains the files from the completion of the Google Cloud Skills Boost Challenge Lab "Cloud Speech API 3 Ways" (ARC132). This project demonstrates the usage of several Google Cloud AI APIs via the command line (`curl`).

---

## Repository Contents

### Core Files

* `commands.sh`: Contains the complete set of `curl` commands used to interact with all API endpoints in this lab.
* `synthesize-text.json`: The JSON request body for the Text-to-Speech API (text to speech).
* `speech_request.json`: The JSON request body for the Speech-to-Text API (audio to text).

### Result Files (API Responses)

* `synthesize-text.txt`: The raw response from the Text-to-Speech API, containing the audio content in base64 format.
* `speech_response_fr.json`: The transcription result from the Speech-to-Text API in JSON format.
* `translated_response.txt`: The text translation result from the Translation API.
* `detection_response.txt`: The language detection result from the Translation API.
