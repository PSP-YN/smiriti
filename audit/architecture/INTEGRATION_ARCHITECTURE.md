# Integration Architecture — Smriti

## Current integration boundary

- Flutter plugins: ObjectBox, Syncfusion PDF, ML Kit OCR, TFLite, secure storage, local auth, file picker, image picker, record and share.
- Android platform channels: TTS and live speech recognition.
- Android JNI: stub LlamaBridge.
- Direct remote APIs: OpenAI, Anthropic and Google BYOK.
- Model downloads: Hugging Face.

## Required interface rules

- Wrap each integration behind an interface.
- Validate provider response schema and handle rate limits/timeouts.
- Keep credentials in platform secure storage.
- Make remote data transfer an explicit opt-in boundary.
- Pin model source revisions and verify hashes/sizes.
- Declare platform support for each capability.
- Test cancellation, malformed responses and service unavailability.

## Status

Source integrations exist with major unverified/stubbed paths. No live API, model or platform test was performed.