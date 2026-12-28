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

The file named widget_test.dart does not pump or assert a widget; it checks AppConstants only. The embedding test checks the vocabulary JSON only when the asset exists, so it can pass without exercising EmbeddingService or loading a model. ChatBloc tests check initial state and event/state class construction, not event handlers or persistence. ObjectBox tests exercise entity construction/serialization and embedding byte conversion, not an initialized database or repository integration. The nine files contain approximately 22 declared test cases by static count. These tests do not constitute end-to-end RAG, offline inference, OCR, audio transcription, deletion, privacy or release acceptance.

## Static test-quality findings
- Test inventory: 9 Dart test files and approximately 22 declared test cases.
- The current suite is concentrated on model/value-object behavior and basic class construction.
- No tests exercise real model inference, model download integrity, semantic embedding output, RAG retrieval ranking, citation grounding, document import/deletion cascades, cloud-data disclosure, Android speech, audio file transcription or actual playback.
- The file named widget_test.dart is not a widget test: it asserts constants without building a widget tree.
- The embedding test is conditional on the vocab file existing and does not fail when the asset is absent; it does not initialize the TFLite interpreter.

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

## Additional test review — 28 December 2026

- Re-read `test/presentation/bloc/chat/chat_bloc_test.dart` and `test/widget_test.dart`. The ChatBloc suite only checks initial state and event/state class construction; it does not exercise event handlers, ObjectBox persistence, malformed `sourcesJson`, RAG success/failure or export. The file named widget_test.dart does not build a widget; it asserts four constants.
- `ChatBloc._onLoadHistory` performs unguarded JSON decode/cast of persisted source metadata. Add a regression test for malformed JSON and mixed-validity rows, plus event-handler tests with a controlled persistence/RAG boundary.
- No tests were executed; these are static coverage findings.