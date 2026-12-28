# Application Flow and Frontend Review — Smriti

**Snapshot:** `main` at `390d12dae002d0a4780c0cbfe0e7be9ce1709430`  
**Method:** Static inspection of selected Flutter entry points, BLoCs, pages, repository and persistence paths. Runtime behavior remains UNVERIFIED.

## Product and navigation flow

The app starts in `lib/main.dart`, registers dependencies through `configureDependencies()`, then chooses onboarding or splash based on SharedPreferences. Splash invokes `AppInitializer.initialize()`, attempts app-lock authentication, and navigates to HomePage. The initialization sequence attempts storage, security, ObjectBox, OCR, embeddings, LLM and temporary model cleanup.

The repository uses Flutter Material, BLoC, GetIt and a layered core/data/domain/presentation layout. The structure is understandable for a single-device application and does not justify microservices.

## Confirmed implementation and gaps

| Area | Status | Evidence and consequence |
|---|---|---|
| App shell/theme | PARTIALLY COMPLETE | MaterialApp, system/light/dark theme and onboarding/splash flow exist. Runtime/navigation tests were not run. |
| Dependency injection | PARTIALLY COMPLETE | `core/di/injection.dart` registers SharedPreferences, datasource, repository and BLoCs. Core AI services and ObjectBox are initialized separately in splash, not represented as injectable interfaces. |
| Chat lifecycle | PARTIALLY COMPLETE | `ChatPage` creates its own `ChatBloc()` despite a ChatBloc also being registered/provided by the root app. This creates redundant state/lifecycle paths and complicates predictable ownership. |
| Document import | PARTIALLY COMPLETE | `ImageCapturePage` constructs `DocumentLocalDataSourceImpl` directly and calls ObjectBox/RAG APIs, bypassing the injected repository and DocumentBloc. |
| Document deletion | BROKEN / INCOMPLETE | The document deletion path removes the file, document row and chunks, but does not visibly cascade to the extracted-text note created by image import. |
| Audio recorder | PARTIALLY COMPLETE | Recording and file deletion exist. `_playRecording()` only displays the path in a snackbar; it does not play audio. |
| Summarization | PARTIALLY COMPLETE | Uses LLMService when ready; otherwise emits a keyword-frequency/excerpt fallback, which is not semantic summarization. |
| Chat export | PARTIALLY COMPLETE | Chat export writes a temporary Markdown file and shares it. Export failure, sensitive-data warnings and retention behavior were not tested. |
| Model settings | PARTIALLY COMPLETE | Model UI lists downloadable GGUFs and status, but no embedding model is available in the catalogue; the displayed embedding readiness is only interpreter initialization state. |
| App lock | UNVERIFIED | Splash checks biometric/PIN paths. Lifecycle re-lock, lockout, bypass resistance and accessibility were not tested. |

## Important architecture findings

1. The UI has two competing chat state ownership paths: root-level GetIt BLoC registration and a page-owned ChatBloc.
2. The import page bypasses the repository abstraction, so the same domain action can be executed through different persistence paths.
3. Document import can create both a document/chunk representation and a note containing extracted text. Deletion does not visibly remove all related representations. Notebook deletion also removes only the notebook row; notes linked by notebookId are not cascaded or reassigned.
4. Initialization treats optional AI subsystems as non-fatal, but the status model does not clearly distinguish “app shell ready” from “local AI ready.”
5. Settings → Clear All Data removes the documents and models directories but does not remove the recordings directory or clear ordinary SharedPreferences keys such as theme/onboarding/active-model state. The UI's broad “all data/settings” promise therefore exceeds the inspected cleanup scope.
5. Chat and summarization can invoke the selected remote provider; product-level local-only messaging must not imply that cloud mode is local.

## Recommended target

- Keep a single application-scoped repository and explicit domain use cases.
- Use one ChatBloc owner; inject it or scope it to ChatPage, but do not instantiate a parallel untracked instance.
- Route every import source through the same repository/use-case pipeline.
- Define document deletion as a transactional cascade over source file, document metadata, chunks, notes, thumbnails, cached text and related chat citations, with recovery for partial failures.
- Make AI readiness a typed capability state: local model ready, embedding ready, OCR ready, transcription ready, cloud provider configured.
- Distinguish a true generated summary from keyword/excerpt fallback in the UI.
- Implement actual playback or remove/disable the Play control.
- Add widget and integration tests for onboarding, import, processing, deletion, chat, settings, app lock, exports and all loading/empty/error states.

## UI/UX assessment

The repository contains separate pages for home, chat, import/capture, audio recording, note editing, notebooks, model management, settings, privacy policy and summarization. This is a reasonable MVP information architecture. No screenshots, accessibility audit, device-size test or usability study was performed. Visual polish cannot compensate for the missing core inference and integrity controls.

## Evidence reviewed

- `lib/main.dart`
- `lib/core/di/injection.dart`
- `lib/core/services/app_initializer.dart`
- `lib/presentation/bloc/chat/chat_bloc.dart`
- `lib/presentation/bloc/document/document_bloc.dart`
- `lib/presentation/pages/chat_page.dart`
- `lib/presentation/pages/image_capture_page.dart`
- `lib/presentation/pages/audio_recorder_page.dart`
- `lib/presentation/pages/summarize_page.dart`
- `lib/presentation/pages/model_download_page.dart`
- `lib/presentation/pages/settings_page.dart`
- `lib/data/datasources/document_local_datasource.dart`
- `lib/data/repositories/document_repository_impl.dart`
- `lib/data/objectbox_store.dart`

## Verification limitations

No Flutter runtime, emulator, physical device, accessibility scanner or automated test command was available during this remote source inspection. All runtime claims remain UNVERIFIED until executed locally.

## Product-flow continuation — 28 December 2026

Additional confirmed defects from the user-facing path:

1. **Clear All Data incomplete:** `SettingsPage._clearAllData` removes ObjectBox, secure storage, `documents/` and `models/`, but does not delete `recordings/` or clear SharedPreferences. This leaves audio recordings and ordinary settings such as theme/onboarding state.
2. **Audio recorder Play button is non-functional:** it only shows the file path; no audio player is invoked.
3. **Audio import not wired:** the picker allows PDF/TXT/MD plus image selection; recorder output is not sent to the datasource or RAG pipeline.
4. **Placeholder transcript becomes indexed data:** datasource accepts non-empty placeholder text from AudioTranscriptionService; ImageCapturePage then indexes it and saves a note.
5. **Cloud provider selection is immediate:** `_saveProvider` persists the selected provider without a consent dialog explaining that query and retrieved document excerpts can be transmitted.
6. **PIN toggle mismatch:** disabling biometric app lock leaves the PIN gate active if a PIN exists.
7. **Markdown mismatch confirmed:** `ImageCapturePage` allows MD, but `AppConstants.documentExtensions` contains only PDF/TXT, so datasource falls through without extracting Markdown text.
8. **Import resource limits:** PDF parser reads the full file into memory; no explicit size/page/resource ceiling was found in the inspected path. Treat exploitability as untested.

Detailed evidence and remediation gates: [CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md](./evidence/CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md).


## Data integrity and capability continuation — 28 December 2026

- **SM-DATA-04:** datasource parser/OCR/audio failures and no-content conditions return non-empty text markers. Import page indexes any non-empty extracted text and creates a note from it; failure markers can therefore become search/RAG source material.
- **SM-DATA-05:** ObjectBox uses scalar IDs without explicit relation/backlink definitions. Notebook deletion removes only the notebook; document deletion removes chunks/document but leaves the derived extracted-text note.
- **SM-DATA-06:** file copy/delete and ObjectBox metadata operations are not shown as atomic across filesystem/database boundaries. Clear-all box removal is sequential; partial failures can leave inconsistent state.
- **SM-PROD-01:** SummarizePage fallback counts frequent words and returns an excerpt or the original text; this is not a semantic summary. Label as extractive preview or disable until a genuine summarizer is available.
- **SM-CHAT-01:** ChatBloc and ChatPage use a fixed `default_session`; only one persistent chat thread is supported by the inspected path.
- `DocumentLocalDataSource.saveDocumentChunks` is an empty method; indexing bypasses it through RAGOrchestrator, weakening the datasource/repository contract.

Detailed evidence: [product-flow continuation](./evidence/CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md).


## Chat persistence and BLoC continuation — 28 December 2026

- **SM-CHAT-02 (Medium / resilience):** `ChatBloc._onLoadHistory` decodes each persisted `sourcesJson` with `jsonDecode` and casts the result without a local error boundary. A malformed row or schema mismatch can throw out of the event handler and prevent the history load from emitting a usable state. This is a source-derived failure path; no corrupted database was created and no runtime failure was reproduced.
- The `ChatBloc` tests cover only initial state and event/state class construction; they do not execute history loading, message sending, persistence, export, malformed JSON or failure recovery. `widget_test.dart` only asserts constants and does not pump a widget.
- Recommended: defensive per-row decoding, typed source schema validation, recoverable diagnostics and tests using malformed persisted source payloads.