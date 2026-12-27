# AI and Machine Learning Audit — Smriti

## Claimed AI capability

Smriti claims offline local LLM inference, semantic search, OCR, Whisper audio transcription and grounded document Q&A with citations.

## Actual source status

| Capability | Status | Evidence |
|---|---|---|
| Local LLM inference | NOT IMPLEMENTED | Dart FFI init/predict calls are TODO/commented; local generation uses simulation. Android JNI bridge stores a path and returns canned text; no llama.cpp runtime is included. |
| GGUF model download | PARTIALLY IMPLEMENTED | Three model entries and streaming download exist. SHA-256 values are placeholders, so integrity verification is bypassed. RAM metadata is not enforced by `canDownloadModel`, which only checks connectivity. |
| Embedding inference | INCOMPLETE | TFLite interpreter path exists but expects an embedding model not provided by the download catalogue. Vocabulary fallback generates synthetic character IDs. |
| Vector retrieval | PARTIALLY IMPLEMENTED | RAG searches embeddings only if initialized; otherwise it falls back to keyword substring matching. |
| RAG generation | PARTIALLY IMPLEMENTED | Context prompt and citation objects exist, but current local output is simulated and remote output is not tested. |
| Citation validation | NOT IMPLEMENTED | Confidence/relevance values are heuristic; no claim-level grounding validator or evaluation corpus is present. |
| Image OCR | PARTIALLY IMPLEMENTED | ML Kit integration and preprocessing exist. Devanagari is routed to Latin recognizer. OCR confidence is not populated from a measured recognition score in the inspected result mapping. |
| Audio transcription | NOT IMPLEMENTED | Service generates placeholder segments/text; no Whisper runtime or model is included. |
| Live speech | PLATFORM-DEPENDENT | Android SpeechRecognizer is used without explicit on-device enforcement; locality varies by device/service. |
| Video understanding | NOT IMPLEMENTED | Video extensions route through the audio placeholder; no frame/audio extraction pipeline exists. |
| Remote AI | PARTIALLY IMPLEMENTED | BYOK adapters for OpenAI, Anthropic and Google are present; network requests, current model availability, costs and data handling were not tested. |

## Model/data governance

- No model weights are committed in the inspected tree.
- Model URLs point to mutable `resolve/main` locations; artifact revisions are not pinned.
- Checksum values are placeholders and the downloader skips verification for those entries.
- Model licences, redistributability and commercial usage rights were not downloaded or legally assessed.
- No training/fine-tuning pipeline is present or required for the current product thesis.
- No model evaluation, drift monitoring or reproducibility manifest exists.

## Security and safety risks

- Retrieved document text is untrusted input and can contain prompt-injection instructions.
- The prompt tells the model to use context only, but this is not a technical sandbox or grounding guarantee.
- Remote BYOK mode transmits query plus retrieved excerpts to the selected provider.
- Local model loading and parser memory use require resource limits and OOM recovery.

## Recommended AI scope

Do not add agentic workflows, fine-tuning or a vector database service. First make one small on-device LLM and one embedding model work reliably on a declared Android device tier. Build a labelled corpus and verify retrieval, citation precision/recall, abstention, latency, RAM, battery and thermal limits. Add speech/video only after a real offline model path exists.

## Acceptance tests

- Real GGUF load and generated tokens in airplane mode.
- Hash mismatch rejection and pinned artifact provenance.
- Exact tokenizer/model compatibility and deterministic embedding shape.
- Retrieval Recall@k/MRR/nDCG and citation precision/recall on a gold corpus.
- Prompt injection, conflicting sources and unsupported question tests.
- Real audio transcription and language/timestamp evaluation.
- Network capture proving local mode has no document-content egress.
- Low-memory/OOM/cancellation and long-document performance tests.

## Limitations

No model was downloaded, loaded or benchmarked. No dataset, model license or provider API was accessed. All runtime AI claims remain UNVERIFIED unless explicitly marked as simulated/stubbed from source.

## Additional source verification — 28 December 2026

Detailed evidence: [CONTINUATION_PLATFORM_REVIEW_2026-12-28.md](./evidence/CONTINUATION_PLATFORM_REVIEW_2026-12-28.md).

- **SM-AI-01:** `LLMService._initContext` does not bind the native functions; local generation calls a simulation path. JNI bridge is not connected to the Dart service.
- **SM-AI-02:** all three GGUF catalogue hashes are literal placeholders; download integrity checks are skipped. URLs are mutable `resolve/main` references and byte-size limits are not enforced.
- **SM-AI-03:** model `minRamMB` metadata is not checked by `canDownloadModel`; that method only checks connectivity.
- **SM-AI-04:** embedding service expects a TFLite model absent from the tree and absent from the GGUF catalogue. Fallback character-derived token IDs are not MiniLM tokenization.
- **SM-AI-05:** audio service fabricates duration, segments, placeholder transcript and confidence; `isAvailable()` always returns true.
- The remote RAG path can send retrieved document excerpts to external providers. Local-only claims must be scoped to local provider mode and verified with network capture.

No model download, model inference, benchmark, network capture or runtime test was performed.
