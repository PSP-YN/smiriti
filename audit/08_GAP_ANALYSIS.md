# Gap Analysis — Smriti

## P0 — Stop claiming the core product is complete
1. Replace local LLM simulation with real, tested inference, or explicitly relabel the feature as a prototype until integrated.
2. Deliver a pinned, integrity-verified embedding model and tested tokenizer/model input contract; otherwise label retrieval “keyword search”.
3. Remove fake audio-transcription output. Implement actual on-device Whisper/another supported runtime, or remove audio-transcription claims and audio indexing until then.
4. Make the user-facing offline/privacy promise match actual behavior. Explicitly disclose cloud mode and platform speech recognition behavior before transmitting any text/audio.

## P1 — Protect user content and correctness
5. Encrypt imported document files and the ObjectBox database (or use an encrypted persistence layer) with a documented key lifecycle. App-private storage is not the same as application-level encryption.
6. Make deletion transactional across original files, extracted text, chunks, notes, thumbnails, chat sources and temporary copies. Add a verified “delete all” that also handles recordings, preferences and model caches.
7. Fix scanned PDF ingestion with page rasterization plus OCR or accurately report unsupported files; preserve page provenance.
8. Implement actual retrieval ranking and measure recall/precision. Replace heuristic “confidence” with a transparent quality signal; verify every displayed citation.
9. Add brute-force delay/lockout for PIN, validate PIN format and length consistently, and test biometric fallback / reset behavior.
10. Require true release signing for release outputs; fail builds when release signing is missing rather than silently using a debug key.

## P2 — Product and maintainability
11. Add deterministic document limits, file-size checks, decompression/parser safeguards, cancellation, progress and recovery.
12. Support app-level audio playback only if retained as a feature; distinguish live speech recognition from transcription of imported audio.
13. Add Android/iOS device matrix and memory/battery/thermal budgets; gate model availability by actual free RAM, storage and ABI.
14. Resolve dependency licensing and package version drift; add a root LICENSE and third-party/model licence inventory.
15. Add integration, failure-mode, privacy and model regression suites. Run them locally without Actions if Actions remain disabled.

## Release gate
Do not call this a production local-AI assistant until offline import → extraction → indexing → retrieval → model inference → answer citation → deletion has passed on real supported devices, including cold start, low-memory, airplane mode and corrupted-file tests.