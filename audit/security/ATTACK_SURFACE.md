# Attack Surface — Smriti

| Surface | Input / boundary | Risk | Current control/evidence |
|---|---|---|---|
| File import | PDF/TXT/image/audio/video | Parser abuse, oversized files, path/content confusion | App-private copy; size/signature limits not verified |
| OCR | Image bytes and extracted text | Decompression/memory abuse, script coverage errors | ML Kit and preprocessing; no corpus tests |
| RAG prompt | Retrieved document text | Prompt injection and ungrounded answer | Prompt instruction only; no validator |
| Model download | Hugging Face URL | Artifact substitution/corruption | HTTPS; checksum placeholders bypass verification |
| BYOK APIs | Query and retrieved excerpts | Data disclosure, cost abuse, provider errors | Secure key storage; consent UX and request budgets unverified |
| Android speech | Microphone/audio | Network speech processing outside local boundary | SpeechRecognizer; no on-device enforcement |
| Local storage | ObjectBox/files/recordings | Data exposure and incomplete deletion | App-private paths; no app-level encryption observed |
| App lock | PIN/biometric | Brute force/lifecycle bypass | Secure storage and local_auth; no backoff test |
| Release artifact | APK/AAB | Debug signing, supply-chain compromise | CI YAML; release debug fallback exists |

## Required hardening

Validate content and size, isolate heavy parsing, pin/hash model files, treat documents as untrusted prompt data, add explicit cloud consent, encrypt stored content, rate-limit PIN, verify deletion, and fail release signing closed.