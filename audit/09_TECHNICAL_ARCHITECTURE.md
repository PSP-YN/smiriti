# Technical Architecture — Smriti

## Current source architecture
Flutter UI and BLoC state management call a local datasource and repository. ObjectBox stores document metadata, chunks, notes, notebooks and chat records. A RAG orchestrator loads chunks, applies optional embedding similarity plus keyword matching, builds a prompt/citation list, and sends that prompt to LLMService. LLMService either routes to configured remote provider adapters or returns simulated content on the local path. Image OCR and PDF text extraction are separate import services; audio indexing currently uses a placeholder.

## Target architecture (keep it local-first and small)
1. **File intake:** allowlisted extension/MIME/size validation, private temporary staging, safe parser isolation, explicit import progress and cancellation.
2. **Extraction:** selectable PDF text extraction; scanned PDF rasterise + on-device OCR; image OCR; actual on-device speech-to-text for supported audio. Do not pretend video is supported until audio/frame extraction exists.
3. **Canonical document layer:** stable document ID, per-page/segment extracted text, provenance, language, extraction status and source-file hash.
4. **Encrypted persistence:** encrypted original files and encrypted metadata/chunks/notes/chat with platform-protected key wrapping; document/key deletion and backup behavior defined.
5. **Indexing:** explicitly versioned embedding model + tokenizer, batch embedding, normalized vectors and a real nearest-neighbor index. Keep BM25/keyword retrieval as a transparent fallback.
6. **Retrieval:** query filters, top-k and score threshold backed by a test corpus; use a real rank-fusion algorithm if called RRF; deduplicate overlapping chunks and retain page/segment metadata.
7. **Inference provider boundary:** default local provider with a real Android runtime (e.g. supported llama.cpp integration) and device-capability gating. Cloud BYOK must be separately opt-in, with clear excerpt disclosure. iOS support must have its own validated runtime or be disabled.
8. **Grounded answer layer:** prompt injection boundaries around imported text, structured citations, claim-to-source checks, low-evidence abstention and non-probabilistic confidence labels.
9. **Lifecycle:** cascade deletion, retention, export and recovery tests; no hidden remote telemetry.

## Performance design
Avoid scanning every stored vector for every query at scale. Benchmark indexing time, query latency, first-token latency, peak RAM, persistent storage, battery and thermal behavior on supported phones. Provide model-size/device fit information based on measured capabilities rather than static minimum-RAM claims.

## Do not overengineer
A modular monolith, single encrypted store, one proven embedding model and one proven local LLM runtime are enough for the first complete product. Do not build cloud accounts, sync, agents or multiple provider integrations before core local privacy and correctness works.