# Model, Retrieval and Data Integrity Review — Smriti

**Snapshot:** `main` at `390d12dae002d0a4780c0cbfe0e7be9ce1709430`  
**Method:** Static review of Dart model, embedding, RAG, import and ObjectBox paths. No model weights were downloaded or executed.

## Model catalogue and runtime

### Local LLM

- `ModelManager.availableModels` lists Gemma 2B Q4, Llama 3.2 1B Q4 and Phi-3 Mini Q4 GGUF downloads.
- Every listed entry uses the literal checksum `sha256_placeholder`.
- The downloader therefore lacks a meaningful pinned SHA-256 integrity guarantee.
- `LLMService.initialize()` loads a library and model path, but its actual FFI binding and inference calls are commented out.
- Local generation routes to `_simulateGeneration`.
- Android's separate JNI bridge is also a stub and returns a fixed sample response.
- The repository tree contains no GGUF model weights, llama.cpp source or prebuilt llama runtime.

**Status:** Local LLM inference NOT IMPLEMENTED end-to-end.

### Embeddings

- `EmbeddingService` expects `models/all-minilm-l6-v2-q.tflite` in application documents storage.
- The model download catalogue only lists three GGUF chat models; it does not provide the TFLite embedding model.
- `assets/vocab.json` exists, but it is a vocabulary file, not the missing TFLite model.
- If vocabulary loading fails, the fallback tokenizer maps character code units to synthetic IDs. Those IDs do not implement a valid MiniLM WordPiece tokenizer contract.
- Embedding initialization errors are caught in AppInitializer, so the app can continue without semantic search.

**Status:** Embedding model delivery and semantic embedding are INCOMPLETE / not available through the shipped model catalogue.

## Retrieval and citation integrity

- RAG retrieval can fall back to substring keyword matching when embeddings are unavailable.
- The function named `_reciprocalRankFusion` combines weighted similarity and keyword scores; it does not implement reciprocal-rank fusion.
- Similarity threshold and score calibration are not backed by a labelled evaluation set.
- Citation relevance uses fixed heuristic values rather than calibrated retrieval evidence.
- No claim-level citation verification or independent citation-grounding evaluation is present in the inspected path.
- The system prompt instructs the model to answer only from context, but prompt wording is not an enforceable grounding control.

**Status:** Basic retrieval and source metadata structures are PARTIALLY IMPLEMENTED. Retrieval quality, citation precision/recall and grounded-answer quality are UNVERIFIED.

## Import and data consistency

- PDF import extracts selectable text only. Scanned/image-only PDFs receive a placeholder instead of page rasterization plus OCR.
- Images use ML Kit OCR; only the Latin recognizer is initialized by default. The script selector has explicit Japanese/Korean/Chinese cases, but Devanagari falls through to the Latin recognizer despite being represented in the OCRScript enum and detector. Devanagari OCR is therefore not correctly wired in this path.
- Audio transcription produces synthetic segments and explanatory placeholder text.
- Video file types are routed to the audio extraction path without an evidenced frame extraction or audio demux pipeline.
- Image import may create a document/chunk record and a separate note with extracted text. Deleting a document does not visibly delete the related note.
- The ObjectBox store persists documents, chunks, notes, chat messages and notebooks. The inspected path does not show an application-level encrypted database layer.

## Data integrity risks

| ID | Severity | Finding | Required verification |
|---|---|---|---|
| SM-DATA-01 | High | Model checksums are placeholders. | Verify pinned immutable artifacts and SHA-256 before atomic promotion. |
| SM-DATA-02 | High | Local LLM output is simulated. | Run real model inference and compare against a deterministic acceptance corpus. |
| SM-DATA-03 | High | Embedding model is absent from download flow. | Verify model, tokenizer, input tensor contract and vector dimensions. |
| SM-DATA-04 | High | Document deletion does not visibly cascade to notes. | Delete test corpus and inspect every persisted representation. |
| SM-DATA-05 | High | Database and source files lack visible application-level encryption. | Device forensic test, backup test and encryption-at-rest design review. |
| SM-DATA-06 | Medium | Scanned PDFs lack OCR fallback. | Test born-digital, scanned and mixed PDFs. |
| SM-DATA-07 | Medium | Audio/video indexing paths are placeholders or incomplete. | Test real media files and confirm transcription/frame extraction. |
| SM-DATA-09 | Medium | Devanagari is detected/declared but routes to the Latin OCR recognizer. | Add explicit Devanagari recognizer mapping and a Kannada/Devanagari/Latin corpus test. |
| SM-DATA-10 | Medium | Notebook deletion leaves linked notes orphaned. | Delete notebook and verify notes are deleted, reassigned or explicitly preserved by product design. |
| SM-DATA-08 | Medium | RAG scores and citations are heuristic. | Evaluate retrieval and claim-level citations against labelled queries. |

## Required target pipeline

```mermaid
flowchart TD
  A[Import file] --> B[Validate type, size and signature]
  B --> C[Extract text / OCR / speech]
  C --> D[Normalize and segment]
  D --> E[Generate embeddings with pinned model]
  E --> F[Persist encrypted source and metadata]
  F --> G[Hybrid retrieval]
  G --> H[Generate answer with real local LLM]
  H --> I[Validate citations and abstention]
  I --> J[Display answer with source/page links]
  J --> K[Deletion and retention lifecycle]
```

The proposed pipeline is a target architecture, not current implementation.

## Required acceptance tests

- Validate exact model hashes and reject mismatches.
- Test embedding tokenizer/model compatibility and deterministic vector dimensions.
- Evaluate retrieval Recall@k, MRR/nDCG and citation precision/recall on a labelled corpus.
- Test unsupported queries, conflicting documents and prompt-injection content.
- Test airplane-mode import, indexing, retrieval and generation.
- Verify no cloud egress in local-only mode.
- Test delete, delete-all, crash recovery, duplicate imports and related-note cleanup.
- Test malformed and oversized documents for parser and storage exhaustion.

## Evidence reviewed

`lib/core/services/model_manager.dart`, `llm_service.dart`, `embedding_service.dart`, `audio_transcription_service.dart`, `ocr_service.dart`, `lib/domain/services/rag_orchestrator.dart`, `lib/data/datasources/document_local_datasource.dart`, `lib/data/objectbox_store.dart`, `lib/data/repositories/document_repository_impl.dart`, `assets/vocab.json`, and Android JNI/CMake bridge files.

## Verification limitations

No model download, model execution, retrieval benchmark, data migration, database mutation, device test or network capture was performed.