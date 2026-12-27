# Threat Model — Smriti

## Assets
- Original imported documents, images, audio and recordings.
- Extracted text, chunks, embeddings, notes, chat history and citations.
- API keys, PIN material and encryption key.
- Downloaded model artifacts and model metadata.
- User privacy preferences and local/cloud mode.

## Threat actors
- Malicious or malformed document author.
- Malicious model artifact host or compromised download.
- Physical attacker with device access.
- Malicious app with local device privileges.
- Third-party LLM provider receiving cloud-mode excerpts.
- Prompt-injection content embedded in imported documents.

## Trust boundaries
1. User-selected files to parser/OCR.
2. Parser output to local database and retrieval.
3. Retrieved untrusted text to LLM prompt.
4. Local app to platform speech/TTS services.
5. Local app to Hugging Face model hosting.
6. Local app to BYOK remote LLM providers.
7. App-private files/database to OS backup and device compromise.

## Threat scenarios
- Parser resource exhaustion from malformed/oversized PDFs or images.
- Prompt injection in retrieved documents manipulates model output.
- Model substitution due mutable URL and skipped checksum validation.
- Physical compromise exposes unencrypted files/database.
- Cloud mode sends sensitive excerpts without user understanding.
- PIN guessing due absent rate limiting.
- Deletion leaves extracted text or recordings behind.
- Initialization reports unavailable services as ready.

## Existing controls
Android cleartext traffic disabled, allowBackup=false, platform secure storage for keys, biometric/PIN flow and app-private file storage.

## Residual risk

High until encryption, model integrity, consent, parser limits, deletion and device tests are completed. No exploit was reproduced; this is a design-level threat model.