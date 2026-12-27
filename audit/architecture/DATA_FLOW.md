# Data Flow — Smriti

## Current data flow

```mermaid
flowchart TD
  A[User selects file] --> B[Copy to app documents]
  B --> C[PDF/TXT/OCR/audio placeholder extraction]
  C --> D[Chunking and indexing]
  D --> E[ObjectBox documents and chunks]
  E --> F[Question]
  F --> G[Keyword/vector retrieval]
  G --> H[Prompt with source excerpts]
  H --> I[Simulated local output or BYOK provider]
  I --> J[Answer and citation metadata]
```

## Privacy boundary

In local provider mode, current LLM output is simulated; actual local inference is not implemented. In BYOK cloud mode, query and retrieved excerpts are sent to the selected third-party provider. Android live speech uses platform SpeechRecognizer without an explicit on-device requirement.

## Target flow

Validate file → extract/OCR → chunk → embed → encrypt/persist → retrieve → local inference → validate claim citations → display. Cloud mode is a separate explicit consent path.

## Status

Diagram reflects inspected source behavior and identified stubs; it is not a runtime packet trace.