# Missing Test Coverage — Smriti

P0/P1 gaps:
- Real local LLM loading/generation in airplane mode.
- Embedding model/tokenizer compatibility and deterministic vector output.
- Retrieval relevance, ranking and citation grounding.
- Unsupported/contradictory questions and prompt-injection documents.
- PDF parser corpus including scanned, malformed and oversized files.
- OCR scripts including Devanagari, Latin, skewed and low-resolution images.
- Audio file transcription and offline speech locality.
- Import consistency and interruption recovery.
- Document/notebook deletion and clear-all completeness.
- Cloud provider consent, data egress and rate-limit behavior.
- PIN brute-force, app lifecycle lock and keychain/keystore behavior.
- Android/iOS build, release signing and upgrade.
- Accessibility and large-text compatibility.
- Model checksum and size validation.

Each gap requires a deterministic test, expected result and recorded environment/version.