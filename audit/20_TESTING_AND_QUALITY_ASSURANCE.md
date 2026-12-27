# Testing and Quality Assurance — Smriti

## Tests present in repository
The inspected main-branch tree contains nine Dart test files:
- embedding_service_test.dart
- error_handler_test.dart
- objectbox_chat_message_test.dart
- objectbox_chunk_test.dart
- objectbox_document_test.dart
- objectbox_note_test.dart
- objectbox_notebook_test.dart
- chat_bloc_test.dart
- widget_test.dart

The visible widget smoke test checks app constants. ChatBloc tests check initial state and event/state class construction. Model tests exist for selected ObjectBox entities. These do not constitute end-to-end RAG, offline inference, OCR, audio transcription, deletion, privacy or release acceptance.

## Tests executed during this audit
**None.** GitHub Actions were not enabled or triggered, and no local Flutter/Android/iOS command was run in this remote source review.

## Required deterministic test suites
1. Parser corpus: born-digital PDFs, scanned PDFs, mixed PDFs, malformed files, encrypted PDFs, large files and multilingual text.
2. OCR corpus: Latin, Devanagari, low-resolution, skewed, rotated and handwritten cases; publish word/error metrics.
3. Embedding tests: pinned model + tokenizer fixtures, vector dimensions, deterministic outputs and retrieval-quality evaluation.
4. RAG tests: exact cited passage coverage, unsupported questions, contradictory documents, prompt-injection documents, duplicate chunks and citation hallucination.
5. LLM tests: real local inference in airplane mode; model load failure, OOM, cancellation, context overflow, low-memory and thermal throttling.
6. Audio tests: speech/noise/multiple speakers/languages, real file transcription, timestamp accuracy and verified offline behavior.
7. Privacy tests: capture network traffic by mode; verify no content leakage in local-only mode; cloud mode sends only disclosed data.
8. Data lifecycle tests: file import, crash recovery, update, delete, delete-all, note cascade, temporary-file cleanup and device backup behavior.
9. Release tests: signed Android APK/AAB, install/upgrade/uninstall, ABI coverage, iOS archive, permission prompts and store policy checks.

## Acceptance threshold
Define minimum supported phone specs and measurable latency, answer quality, OCR WER, citation accuracy, crash-free sessions, storage footprint and battery/thermal budgets before public launch. Retain test corpus versions and model hashes so results can be reproduced.