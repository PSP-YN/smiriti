# Product Flow and Data Lifecycle Continuation — Smriti

**Review date:** 2026-12-28 (Asia/Kolkata)  
**Repository:** PSP-YN/smiriti  
**Branch:** main  
**Method:** GitHub online integration only; source inspection, no local machine, Desktop Commander, CI, app execution or device tests.

## Scope

Reviewed the audio recorder, image/document import page, note editor, notebook detail page, onboarding, privacy policy, settings, summarization, home page, document datasource, repository implementation, ObjectBox store, splash authentication and model settings flows.

## Confirmed findings

### SM-UX-01 — Audio recorder's Play action does not play audio
**Severity:** Medium | **Status:** CONFIRMED FROM SOURCE  
Evidence: `lib/presentation/pages/audio_recorder_page.dart`, `_playRecording()` only displays the saved path in a snackbar. No playback engine or player API is invoked. The UI exposes a Play button that has no playback behavior.  
**Required:** implement actual playback with lifecycle/error handling or remove/disable the Play control until supported.

### SM-DATA-01 — Clear All Data leaves recordings and ordinary preferences
**Severity:** High | **Status:** CONFIRMED FROM SOURCE  
Evidence: `lib/presentation/pages/settings_page.dart`, `_clearAllData()` clears secure storage and ObjectBox, then recursively deletes only `documents` and `models` under the application documents directory. `AudioRecorderPage` writes recordings under `recordings/`; this directory is not deleted. The code does not clear SharedPreferences, so values such as theme and onboarding state persist. The dialog says “settings” are deleted; the cleanup does not meet that claim.  
**Impact:** user recordings and ordinary preferences survive an advertised full wipe.  
**Required:** enumerate every storage location and preference; implement an idempotent cleanup plan, report partial failure, and verify post-delete filesystem/database/preferences state.

### SM-DATA-02 — Audio file import is not exposed by the import UI
**Severity:** High | **Status:** CONFIRMED FROM SOURCE  
Evidence: `lib/presentation/pages/image_capture_page.dart` imports images via ImagePicker and documents via FilePicker restricted to `pdf`, `txt`, `md`. It does not expose an audio-file picker. `DocumentLocalDataSourceImpl` contains audio-extension processing, but the user-facing import route does not route audio files into it. AudioRecorder saves a separate recording but does not pass it to the document datasource or RAG index.  
**Impact:** README's “Import PDFs, images, and audio” capability is not implemented end-to-end.

### SM-DATA-03 — Placeholder transcription is persisted and indexed as if it were extracted text
**Severity:** High | **Status:** CONFIRMED FROM SOURCE  
Evidence: `lib/data/datasources/document_local_datasource.dart` calls `AudioTranscriptionService.transcribe` for audio extensions and returns `result.text` as extracted text. The transcription service returns non-empty placeholder copy and fabricated segments, so datasource saves it as document extracted text. `ImageCapturePage` indexes non-empty extracted text into RAG and creates a note from it.  
**Impact:** false transcript text can be stored, searched, summarized or cited as if it came from the user's recording. Mark transcription unavailable and never index placeholder/error text as document content.

### SM-PRIV-02 — Cloud provider switch has no point-of-selection consent step
**Severity:** High | **Status:** CONFIRMED FROM SOURCE  
Evidence: `SettingsPage._saveProvider` directly calls `SecureStorageService.setActiveProvider(value)` and updates state. No confirmation dialog or data-flow explanation is shown at selection time. The policy says the user “explicitly” switches providers, but the switch itself does not explain that future queries and retrieved excerpts may be sent to the provider.  
**Impact:** a provider selection can silently change data egress behavior. Require a clear, separate opt-in with provider identity, data categories, purpose, privacy link and a way to revert to local mode.

### SM-PRIV-03 — Privacy policy contradicts itself within the same screen
**Severity:** High | **Status:** CONFIRMED FROM SOURCE  
Evidence: `privacy_policy_page.dart` first states “100% Offline — Your Data Never Leaves Your Device” and says no data is transmitted to any server or cloud service. Later in the same screen, “Optional Cloud AI Providers (BYOK)” discloses that queries and relevant note excerpts are sent to OpenAI, Anthropic or Google. Settings and onboarding repeat absolute “100% offline” wording.  
**Impact:** user-facing privacy representations are internally inconsistent. Replace absolutes with precise mode-specific descriptions.

### SM-AUTH-07 — Disabling biometric app lock can leave PIN gate active
**Severity:** Medium | **Status:** CONFIRMED FROM SOURCE  
Evidence: `SettingsPage._toggleAppLock(false)` only sets the biometric app-lock flag false; it does not remove a configured PIN. In `SplashPage._initializeApp()`, when `appLockEnabled` is false but `hasPin` is true, the else-if branch still sets `_needsPinAuth = true`. Thus disabling the app-lock toggle does not disable the startup PIN gate.  
**Impact:** settings UI says app lock is disabled while a PIN remains enforced. Define whether PIN is an independent lock mode or subordinate to the app-lock toggle, and make UI/state transitions consistent.

### SM-IMPORT-01 — Import path has no visible file-size/resource guard
**Severity:** Medium/High | **Status:** SOURCE REVIEW FINDING  
Evidence: `DocumentLocalDataSourceImpl.saveDocument` copies the source file before parsing; PDF extraction reads the complete file into memory with `readAsBytes()`. The reviewed path has no explicit maximum file size, page count, decompression/resource budget or cancellation threshold.  
**Impact:** oversized or maliciously constructed files can exhaust storage/RAM or degrade responsiveness. Add file/page/decoded-image limits and resource-bounded processing. Dynamic exploitability is untested.

### SM-IMPORT-02 — Markdown appears selectable but has no dedicated datasource extraction
**Severity:** Medium | **Status:** CONFIRMED FROM SOURCE  
Evidence: import picker allows `md`; datasource dispatches only configured document extensions and text extraction branch checks `txt` only (see `document_local_datasource.dart`). `AppConstants.documentExtensions` contains only `pdf` and `txt`, so `.md` is not handled by the datasource's document branch and falls through to an empty extracted-text list. This is confirmed from `lib/core/constants/app_constants.dart` and `lib/data/datasources/document_local_datasource.dart`.

## Other observations

- Onboarding says “all data stays on your device / no cloud” despite cloud provider options.
- Audio recorder creates `recordings/` but does not connect the recording to document indexing.
- Home page search reloads notes on each keystroke without an explicit debounce; performance impact needs measurement.
- Notebook creation allocates two TextEditingControllers inside the dialog flow; disposal should be checked after dialog completion.
- File import and repository layers are not consistently mediated through the injected repository; existing application-flow report documents this architectural inconsistency.
- PDF extraction reads all bytes at once and returns error strings as extracted text on parse failure; ensure error strings are not indexed as source content.

## Required verification and remediation gates

1. Test Clear All Data against documents, recordings, model files, ObjectBox, secure storage, SharedPreferences and app restart.
2. Test audio record → playback → import/index → deletion end-to-end.
3. Verify all supported extensions against picker, datasource, parser and acceptance matrix.
4. Ensure placeholder/error strings never become searchable/citable user content.
5. Test app-lock toggle/PIN combinations and cold start/resume behavior.
6. Validate provider selection consent and network egress with a capture in local and cloud modes.
7. Add large-file and malformed-document resource-limit tests.

## Explicit limitations

No runtime test, device test, network capture, forensic deletion test, accessibility test or file-fuzzing run was performed. This is source evidence, not a reproduced runtime exploit. Audit remains PARTIAL / NOT COMPLETE. No application implementation was changed.
