# System Design — Smriti

## Current system

Flutter client with local ObjectBox persistence, file-system document/model storage, OCR/PDF services, a RAG orchestrator, a simulated local LLM facade and optional direct-to-provider BYOK requests. Android native code exposes speech/TTS channels and a stub JNI LLM bridge. No first-party server was identified.

```mermaid
flowchart TD
  UI[Flutter pages and BLoCs] --> Repo[Document repository]
  Repo --> DS[Local document datasource]
  DS --> FS[App-private files]
  DS --> OB[ObjectBox store]
  OB --> RAG[RAG orchestrator]
  RAG --> EMB[Embedding service]
  RAG --> LLM[LLM service]
  LLM --> SIM[Simulated local output]
  LLM --> CLOUD[Optional BYOK provider adapters]
  UI --> OCR[ML Kit OCR]
  UI --> STT[Android speech channel]
```

## Target system

```mermaid
flowchart TD
  UI[Flutter UI] --> UC[Domain use cases]
  UC --> IMP[Validated import pipeline]
  IMP --> EX[PDF text / scanned OCR / image OCR]
  EX --> CH[Chunking and metadata]
  CH --> ENC[Encrypted local persistence]
  CH --> EMB[Pinned embedding runtime]
  EMB --> RET[Hybrid retrieval]
  RET --> GEN[Real local LLM runtime]
  GEN --> VAL[Citation and abstention validator]
  VAL --> UI
  UI --> DEL[Deletion/export lifecycle]
  DEL --> ENC
```

## Design decisions

- Keep a modular monolith; the product is a personal mobile app, not a distributed service.
- Treat model runtime, embeddings, OCR, storage and provider adapters as independent interfaces.
- Use one ingestion pipeline for every supported file source.
- Separate local-only and cloud modes at the domain boundary.
- Model service readiness explicitly; initialization must not silently mark failed AI components ready.
- Use durable import/download state and cleanup journals for multi-step file/database operations.

## Trust boundaries

Untrusted documents, OCR output and imported media must not be treated as trusted instructions. External model providers receive document excerpts only after explicit user selection and consent. The app's local database/filesystem boundary is not a substitute for encryption.

## Verification status

The current design diagram is derived from static code inspection. The target design is a recommendation. No runtime trace, load test or security boundary test was performed.