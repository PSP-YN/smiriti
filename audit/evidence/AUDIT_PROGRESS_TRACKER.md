# Audit Progress Tracker — Smriti

**Last updated:** 2026-12-28 (Asia/Kolkata)  
**Repository:** https://github.com/PSP-YN/smiriti  
**Working branch:** `main`  
**Last source baseline checked:** `7f905feae793fc2eaa58d746932f71080b45c02f`  
**Method:** GitHub online integration only. No local machine or Desktop Commander.

## Current status

**PARTIAL / NOT COMPLETE**

The audit pack is substantial, but a complete repository audit cannot be claimed. The source tree contains 149 non-audit blobs, including 59 Dart files and 9 Dart test files. Selected major source paths have been inspected, but not every non-audit blob has been read line-by-line. No tests/builds/device checks/security runtime tests were executed.

## Verified repository snapshot

At the beginning of the 28 December continuation:
- 326 tree entries / 244 blobs
- 149 non-audit blobs
- 95 audit Markdown files
- Main HEAD: `7f905feae793fc2eaa58d746932f71080b45c02f`

Two continuation evidence reports have since been created:
- `evidence/CONTINUATION_PLATFORM_REVIEW_2026-12-28.md`
- `evidence/CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md`

Audit-only changes were compared against the source baseline; no file outside `audit/` changed in the continuation.

## Work completed / source paths inspected

| Area | Status | Evidence / boundary |
|---|---|---|
| Repository tree, README, pubspec and commit history | PARTIAL / reviewed | Remote tree and selected history; not every blob/history page |
| Product thesis, feature inventory, roadmap and startup reports | DOCUMENTED | Existing audit documents; customer demand/revenue not independently validated |
| Core LLM/model/embedding/OCR/audio/security/network services | PARTIAL / key paths reviewed | `llm_service`, `model_manager`, `embedding_service`, `ocr_service`, `audio_transcription_service`, `secure_storage_service`, `remote_llm_service`, `http_client`, `app_initializer` |
| Frontend screens | PARTIAL / major screens reviewed | Home, chat, import, audio recorder, model download, note editor, notebook detail, onboarding, privacy, settings, splash, summarize |
| BLoC/state | PARTIAL / reviewed | Chat and document BLoCs, events and states |
| Data layer | PARTIAL / reviewed | Datasource, repository, ObjectBox store, document/chunk entities and selected models |
| Android native/platform | PARTIAL / key paths reviewed | Manifest, Gradle, CMake, C++ bridge, Kotlin bridge, network security, FileProvider paths, Android workflow |
| iOS platform | PARTIAL / selected paths reviewed | Info.plist, privacy manifest, AppDelegate; Podfile/Xcode build/signing not fully inspected |
| GitHub workflows | CONFIGURATION INSPECTED | Android/iOS workflow metadata reports active; queried run list empty; no workflow executed |
| Dart test suite | STATIC INVENTORY ONLY | Nine test files, 22 declared tests, corrected 77 assertions; tests not run |
| Security/privacy | STATIC SOURCE REVIEW ONLY | No device/penetration/network/deletion-forensics tests |
| Business/market | HYPOTHESES DOCUMENTED | No interviews, paid pilots, pricing tests or validated revenue |
| Architecture and diagrams | DOCUMENTED | Source-derived current and proposed design; not runtime validated |

## Verified high-priority findings

1. Local LLM inference is simulated; the native bridge is a stub and is not connected to Dart FFI.
2. Audio transcription returns fabricated duration/segments/text; that placeholder can be persisted and indexed.
3. Embedding model is absent from the download catalogue and repository tree; tokenizer fallback is synthetic.
4. All GGUF catalogue hashes are placeholders; download checksum verification is bypassed and URLs are mutable.
5. Android release configuration falls back to debug signing if production signing is absent.
6. Cloud provider selection has no point-of-selection consent; RAG prompt can include retrieved document excerpts.
7. README, onboarding, settings and privacy policy make absolute offline claims that conflict with optional cloud providers.
8. Clear All Data omits recordings and ordinary SharedPreferences.
9. Audio recorder Play action does not play audio; audio recording is not connected to document import/RAG.
10. PIN app-lock state is inconsistent: disabling biometric app lock does not remove an existing PIN startup gate.
11. Markdown is selectable in the import picker but not supported by AppConstants/datasource dispatch.
12. PDF import reads the entire file into memory; explicit size/page/resource limits were not found in the reviewed path.
13. AppInitializer can mark optional services successful after inner catch blocks swallow initialization errors.

See the two continuation reports and linked security, privacy, AI, DevOps, feature and application-flow audits for file-level evidence.

## Remaining work before audit completion

### Static source review
- Read every remaining non-audit blob or explicitly classify generated/binary/metadata files as not applicable.
- Finish all remaining data models, UI widgets, BLoC paths, error handling and generated ObjectBox schema review.
- Review full Android Gradle settings, ProGuard, wrapper, native channels and all manifest variants.
- Review iOS Podfile, project build settings, entitlements, signing and platform privacy requirements.
- Review pubspec.lock and dependency tree for exact versions, transitive dependencies, known advisories and license compatibility.
- Reconcile all README/onboarding/privacy/settings claims with actual source behavior.
- Reconcile feature matrix, risk register, task breakdown, acceptance criteria and final verdict.

### Runtime and operational evidence
- Run formatter, analyzer, tests, Android build and iOS build only through a user-authorized, cost-safe execution route. GitHub workflow definitions are active; do not trigger them without explicit permission because the user's Actions usage constraint remains important.
- Device test document import, OCR, RAG, citation quality, audio, app lock, deletion, backup/restore, low-memory and offline behavior.
- Network capture local vs cloud mode.
- Security test file parsing, model integrity, data-at-rest, PIN throttling, lifecycle lock and deletion.
- Validate model licences, API provider terms and app-store disclosures.
- Conduct customer interviews and willingness-to-pay tests before treating startup feasibility as validated.

## Operating controls

- Use GitHub online integration only; do not use Desktop Commander or the user's computer.
- Do not trigger/enable/disable Actions or change repository settings.
- Do not modify application source, tests, secrets, deployments, releases or production data.
- Continue documentation-only commits under `audit/`.
- Preserve PARTIAL status until every required area has evidence and limitations are reconciled.


## Additional data-model and product logic review — 28 December 2026

- Reviewed the error handler, ObjectBox chat/note/notebook models, domain document/chunk entities, ChatBloc, ChatPage, SummarizePage and generated ObjectBox schema excerpt.
- Added SM-DATA-04 (parser/OCR/audio failure markers indexed as source content), SM-DATA-05 (scalar IDs/no enforced cascades), SM-DATA-06 (filesystem/database lifecycle not atomic), SM-PROD-01 (keyword/excerpt fallback is not semantic summarization), SM-CHAT-01 (single hard-coded chat session), and the no-op datasource chunk-save contract finding.
- Updated database, feature inventory, application-flow and risk reports. These are static findings; no runtime failure was reproduced.
- Current audit status remains PARTIAL / NOT COMPLETE.


## Build, dependency and license review — 28 December 2026

- Reviewed Android build plugin/wrapper versions, ProGuard, iOS Podfile/Xcode target settings, pubspec.lock and repository license metadata.
- Confirmed README's MIT statement is unsupported by a root license file; GitHub metadata returns `license: null`. Lockfile contains 164 resolved package entries; no SBOM or license/advisory scan exists in the audit evidence.
- Android AGP 9.3.1 / Gradle 9.5.0 / Kotlin 2.4.20 appears compatible according to official matrices, but compilation is unverified. iOS Podfile/Xcode deployment target mismatch remains.
- Added [CONTINUATION_BUILD_LICENSE_REVIEW_2026-12-28.md](./CONTINUATION_BUILD_LICENSE_REVIEW_2026-12-28.md) and updated licensing/build risk reports.
- Audit remains PARTIAL / NOT COMPLETE.


## Final remote checkpoint for this continuation — 28 December 2026

- Pre-checkpoint main HEAD snapshot (before the final checkpoint documentation commits): `67f84f89dfd9097e05489eee6f6d83b2030b2ef7`.
- Remote tree: 330 entries, 248 blobs, 149 non-audit blobs and 99 audit Markdown files.
- Compared against the source baseline at start of this continuation: 23 changed blobs, all under `audit/`; zero application/configuration/test files changed.
- Audit INDEX contains 102 relative links with no missing targets; INDEX.md is the only intentionally self-unlinked audit Markdown file.
- No tests, formatter, analyzer, Android/iOS builds, Actions workflows, device tests, network captures or security runtime tests were run.
- Current audit status: PARTIAL / NOT COMPLETE.


## Native platform deep-dive — 28 December 2026

- Re-reviewed Android JNI/CMake bridge, Kotlin native bridge, MainActivity channels, manifest, transport config and FileProvider paths; Android signing/build configuration; iOS project, Podfile, privacy manifest, Info.plist, AppDelegate/SceneDelegate, xcconfigs and RunnerTests; pubspec dependency override and both CI workflow YAML files.
- Added [CONTINUATION_NATIVE_PLATFORM_DEEP_DIVE_2026-12-28.md](./CONTINUATION_NATIVE_PLATFORM_DEEP_DIVE_2026-12-28.md).
- Confirmed JNI is a global stub returning canned generation and hard-coded model metadata; file transcription returns placeholder text; Android generic speech recognizer does not guarantee on-device recognition; iOS RunnerTests is empty; privacy manifest requires data-flow reconciliation; dependency override rationale is absent.
- Android workflow builds and uploads release artifacts while app Gradle can fall back to debug signing if release credentials are absent. No workflow was triggered and no build/test was run.
- Source coverage is broader, but remaining non-audit files still require explicit classification/review; dynamic tests, device/network/privacy/security checks and market validation remain outstanding. Audit status remains PARTIAL / NOT COMPLETE.


## CI syntax and chat-state review — 28 December 2026

- Cross-checked the Android workflow's direct secret reference in a step-level `if:` against GitHub's official workflow syntax. GitHub explicitly prohibits direct `secrets` references in `if:`; documented as **SM-CI-01**. No workflow was triggered.
- Re-read ChatBloc event/state handlers, ObjectBox chat storage and related tests. Added **SM-CHAT-02**: malformed persisted `sourcesJson` can throw during history load; test coverage does not exercise handlers or corrupt persistence.
- The current static pass still does not replace a Flutter test run, Android/iOS build, device test or runtime verification. Audit remains PARTIAL / NOT COMPLETE.

## Theme and accessibility continuation — 28 December 2026

- Re-read theme tokens, animation utilities and shared chat/document/empty/loading widgets. Calculated contrast ratios for source-defined combinations; added SM-UX-01 and [CONTINUATION_THEME_ACCESSIBILITY_REVIEW_2026-12-28.md](./CONTINUATION_THEME_ACCESSIBILITY_REVIEW_2026-12-28.md).
- Identified multiple color-token pairs below WCAG AA normal-text contrast (including light primary gold 2.17:1 and dark input hint 3.40:1). These are static token calculations, not a rendered-screen or full WCAG assessment.
- Documented animation lifecycle and semantic-control review points. No screenshot, screen reader, text scaling, device or automated accessibility test was performed.

## Dart test source re-review — 28 December 2026

- Re-read all nine Dart test files, including embedding/error-handler tests, all five ObjectBox model tests, ChatBloc tests and widget_test.dart.
- Confirmed test intent remains predominantly entity/value-object construction, serialization and byte-vector conversion. The embedding test silently skips its assertions when the vocab asset is absent; ChatBloc tests do not execute handlers; widget_test.dart does not pump a widget. The inventory remains 22 declared tests / 77 assertions by static count.
- No test command was run. Test execution, Flutter analyzer/formatter and Android/iOS builds remain unverified.