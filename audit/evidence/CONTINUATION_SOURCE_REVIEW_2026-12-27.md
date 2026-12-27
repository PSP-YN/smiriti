# Continuation Source Review — Smriti

**Review date:** 27 December 2026 (Asia/Kolkata)  
**Repository:** [PSP-YN/smiriti](https://github.com/PSP-YN/smiriti)  
**Remote branch:** `main`  
**Remote HEAD at review:** `c5c78e7cc6d1ad6941fa51ddd14a7eeec50330bb`  
**Assessment:** PARTIAL — additional static source verification; runtime validation remains blocked.

## 1. Snapshot integrity

The current recursive Git tree contains 325 entries and 243 blobs: 149 non-audit blobs and 94 audit Markdown files. Comparing the current tree (`5da995b1d8a32eb89d3e551407f8b0a1e350104b`) with the prior inventory tree (`5e18a527853ae53809501e0f850653704e0d0f06`) found only two changed paths:

- `audit/AUDIT_CHANGELOG.md`
- `audit/evidence/FILE_INVENTORY.md`

No non-audit file changed between those snapshots. The previous inventory's recorded commit/tree is therefore historical, not the current HEAD; this report records the newer checkpoint.

## 2. Additional source paths reviewed

The continuation review re-opened and cross-checked the following implementation paths:

- AI/retrieval: `lib/core/services/llm_service.dart`, `embedding_service.dart`, `model_manager.dart`, `remote_llm_service.dart`, `audio_transcription_service.dart`, `ocr_service.dart`, `lib/domain/services/rag_orchestrator.dart`.
- Import and persistence: `lib/data/datasources/document_local_datasource.dart`, `lib/data/objectbox_store.dart`, `lib/data/repositories/document_repository_impl.dart`, ObjectBox document/note/notebook entities.
- Application lifecycle and UI: `lib/main.dart`, dependency injection, `app_initializer.dart`, chat/document BLoCs, image capture, audio recorder, note editor, notebook detail, settings, model download and privacy-policy pages.
- Native/release: Android CMake, C++ bridge, Kotlin bridge and MainActivity, Android Gradle configuration/manifest, Android and iOS workflow files, iOS privacy manifest.
- Tests and product documentation: selected service/BLoC tests, README, deployment/security documentation and existing audit reports.

## 3. Confirmed implementation findings

| ID | Severity | Finding and evidence |
|---|---|---|
| SM-CONT-01 | Critical | Local generation is still simulated. `LLMService._initContext` and generation FFI calls are TODO/commented; `_simulateGeneration` returns authored placeholder text. Android `llama_bridge.cpp` also returns a canned response and does not link llama.cpp. |
| SM-CONT-02 | High | The Android CMake project explicitly describes itself as a stub. The inspected app Gradle file has no `externalNativeBuild` wiring for that CMake project. The Kotlin bridge is not called from the inspected MainActivity/Dart path. Native inference is not established. |
| SM-CONT-03 | High | `EmbeddingService` expects `models/all-minilm-l6-v2-q.tflite`; `ModelManager.availableModels` contains only three GGUF chat models. The app's model-download catalogue does not deliver the embedding artifact. |
| SM-CONT-04 | High | All listed GGUF models use `sha256_placeholder`; the downloader explicitly skips checksum verification for that sentinel. The declared `minRamMB` is not enforced by `canDownloadModel`, which only checks connectivity. |
| SM-CONT-05 | High | `AudioTranscriptionService.transcribe` emits fixed placeholder segments/text; it does not invoke Whisper. `isAvailable()` returns true regardless of model availability. |
| SM-CONT-06 | High | Imported image/OCR text is copied into a separate `ObjectBoxNote` in `ImageCapturePage`. Document deletion removes the source document and chunks, not this derived note; this confirms a residual-copy deletion defect. |
| SM-CONT-07 | Medium/High | Audio recordings are saved under the app documents `recordings/` directory. Settings → Clear All Data clears secure storage, ObjectBox boxes and only the `documents/` and `models/` directories; it does not delete `recordings/` or clear SharedPreferences. The success message therefore overstates deletion completeness. |
| SM-CONT-08 | Medium | `ObjectBoxStore.deleteNotebook` removes only the notebook row. Notes referencing its notebook ID remain orphaned. |
| SM-CONT-09 | Medium | Nested catches in `AppInitializer` swallow ObjectBox, OCR, embedding and LLM initialization failures. The outer step loop can then mark those steps successful, concealing missing capabilities in the initialization report. |
| SM-CONT-10 | Medium | The function named `_reciprocalRankFusion` combines weighted raw vector and keyword scores (0.7/0.3); it does not implement rank-based reciprocal-rank fusion. Citation relevance is assigned fixed values (0.85/0.5), and confidence is derived from those heuristics rather than calibrated answer correctness. |
| SM-CONT-11 | Medium | OCR script selection falls back to the Latin recognizer for Devanagari. The PDF path extracts selectable text but does not rasterize scanned pages for OCR. |
| SM-CONT-12 | High | Android release signing falls back to the debug signing config when release signing material is absent. A release-labelled artifact can therefore be built with a debug certificate. |
| SM-CONT-13 | Medium | The README and onboarding/privacy copy make absolute offline/data-locality claims, while BYOK cloud providers transmit the assembled RAG prompt and retrieved document excerpts. Android live SpeechRecognizer is not explicitly constrained to on-device recognition. |
| SM-CONT-14 | Medium | README declares MIT licensing, but the current repository root contains no LICENSE file. Third-party package/model licensing remains unverified. |

These are source-confirmed defects or implementation gaps, not reproduced runtime exploits. See the corresponding existing detailed reports under `audit/` for remediation plans.

## 4. Local runtime verification attempt

Desktop Commander device `PSP` was online during this continuation. Read-only checks found:

- Expected local checkout `/home/psp/projects/smiriti` does not exist.
- A search under `/home/psp` to depth 7 found no local working checkout; only Cursor metadata directories with similar names were present.
- `flutter` and `dart` executables were not found. The shell PATH contains a stale `/home/psp/flutter/bin` entry, but no executable was found in the checked SDK locations.
- Git is installed. Available disk space was sufficient, but no clone or SDK installation was initiated.

Consequently, local Git status, uncommitted changes, local-only branches/remotes and runtime test execution remain unavailable. No repository clone, dependency installation, build, test, source modification, deployment, release or Actions run was performed.

## 5. Test and production status

- Nine Dart test files are present in the remote tree; the existing static audit counted approximately 22 declared test cases.
- `flutter test`, `flutter analyze`, formatting checks, Android/iOS builds and device tests were NOT RUN.
- GitHub Actions workflows exist in the repository, but this audit did not enable or trigger Actions.
- No end-to-end offline inference, embedding, OCR, audio transcription, deletion-forensics, network-capture, performance, accessibility or penetration test has been completed.

**Production verdict remains: NOT READY.**  
**Startup verdict remains: technical prototype only; not a company priority until core local-AI/privacy claims are real and a narrow paying customer segment is validated.**

## 6. Next verified work

1. Locate or restore the intended local checkout and Flutter SDK; inspect local Git status before any operation.
2. Run formatter, analyzer and test suite only after confirming a clean, preserved working tree and dependency availability.
3. Build Android debug/release locally without publishing; verify release signing fails closed when credentials are absent.
4. Exercise import, OCR, deletion, clear-all, model download integrity and RAG flows on a real Android device.
5. Verify airplane-mode inference, model/tokenizer provenance, network egress, data-at-rest protection and full deletion.
6. Complete remaining line-by-line review of unreviewed UI/platform/configuration files, then reconcile the central audit verdict and evidence inventory.

**Audit status: PARTIAL / NOT COMPLETE.** No roadmap implementation was authorized or started.


## 7. Project history cross-check

The repository commit history and original first-commit planning files establish the following chronology:

- **30 April 2026 — first commit:** the initial workflow described Smriti as a Flutter offline RAG notebook for personal documents, with local PDF/text ingestion, ObjectBox chunk storage, 384-dimensional MiniLM embeddings, llama.cpp inference, source citations, summarization, and local audio transcription as planned milestones.
- **30 April 2026 — weekly summaries:** Week 2 self-reported AES-256-CBC document encryption and local embeddings; Weeks 3–4 self-reported FFI/native llama.cpp integration; Week 5 self-reported Whisper and multi-script OCR; Weeks 6–7 declared the app production-ready; Weeks 8–9 declared final production readiness. These are historical project-authored claims, not independently verified test evidence.
- **11 May 2026 — “comprehensive production audit” commit:** the commit message claimed OCR/RAG/STT accuracy improvements, security hardening and zero lint errors.
- **28 June 2026 — optimisation/auth commit:** the commit message claimed APK reduction from 112 MB to 20 MB, document import and authentication improvements.
- **26 December 2026 — production-hardening commit:** added Android/iOS CI scaffolding, native platform changes and release configuration.
- **27 December 2026 — audit work:** source-based audit documentation was added and revised. The continuation commits in this report are documentation-only.

The current implementation does not substantiate several earlier weekly-summary claims. In particular, current main has no `lib/core/services/encryption_service.dart` (it is present in the first commit/history but absent from the current tree), no working llama.cpp inference, no Whisper transcription and no delivered embedding-model download. Historical “production-ready” labels must therefore be treated as self-reported milestones, not proof of current product readiness.

## 8. Test inventory — independent static recount

All nine Dart test files were fetched and their test declarations counted. The result is **22 declared tests and 82 expect() assertions** across the files inspected:

| Test file | Declared tests | Main coverage |
|---|---:|---|
| `test/core/services/error_handler_test.dart` | 5 | Exception construction and user-facing error formatting |
| `test/data/models/objectbox_chat_message_test.dart` | 3 | Chat entity construction/default ID |
| `test/data/models/objectbox_chunk_test.dart` | 2 | Embedding byte-vector round-trip/null behavior |
| `test/data/models/objectbox_document_test.dart` | 3 | JSON serialization/deserialization |
| `test/data/models/objectbox_note_test.dart` | 3 | Note entity construction/default ID |
| `test/data/models/objectbox_notebook_test.dart` | 1 | Notebook entity construction |
| `test/widget_test.dart` | 1 | App constants only; this is not a widget-rendering test |
| `test/core/services/embedding_service_test.dart` | 1 | Vocabulary JSON shape only; no real TFLite inference |
| `test/presentation/bloc/chat/chat_bloc_test.dart` | 3 | Initial state and event/state type definitions |

The suite has no declared end-to-end import-to-answer test, real ObjectBox persistence integration test, local inference test, real embedding output test, OCR corpus test, Whisper test, cloud-provider contract test, document deletion/clear-all test, authorization test, or UI interaction/accessibility test. This is a static inventory only; none of the 22 tests was executed.

## 9. Additional UI surface reviewed

The continuation also inspected `home_page.dart`, `chat_page.dart`, `chat_bubble.dart`, `empty_state.dart`, `loading_indicator.dart`, `app_theme.dart`, `app_animations.dart`, `document.dart`, `document_chunk.dart` and chat event definitions. The existing audit's core UI/database conclusions remain consistent: home notebook deletion does not cascade notes; chat history uses the single hard-coded `default_session`; the app's theme and animation primitives are present but their accessibility/performance behavior has not been device-tested.

**Status remains PARTIAL / NOT COMPLETE.** The source/history review has increased, but no runtime verification or user/customer validation has been substituted for it.
