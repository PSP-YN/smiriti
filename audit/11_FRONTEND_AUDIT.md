# Frontend Audit — Smriti

**Scope:** Static inspection of Flutter application shell, routing/navigation, pages, state management and UI-facing service status. No widget, emulator or accessibility test was run.

## Architecture observed

- Flutter Material application with light/dark/system theme.
- Onboarding → splash initialization/app lock → home navigation.
- Main pages: Home, Chat, Import Documents, Audio Recorder, Note Editor, Notebook Detail, Summarize, Settings, AI Models and Privacy Policy.
- State management uses flutter_bloc for ChatBloc and DocumentBloc, with GetIt registrations.
- Most notebook/note/home/settings pages access ObjectBoxStore directly rather than a domain repository/use-case boundary.

## Findings

| ID | Priority | Status | Finding |
|---|---|---|---|
| SM-FE-01 | P1 | PARTIALLY IMPLEMENTED | ChatPage creates its own ChatBloc while the root app also provides a GetIt ChatBloc. State ownership is redundant and inconsistent. |
| SM-FE-02 | P1 | PARTIALLY IMPLEMENTED | ImageCapturePage constructs DocumentLocalDataSourceImpl directly and writes ObjectBox/RAG records, bypassing DocumentRepository and DocumentBloc. |
| SM-FE-03 | P1 | BROKEN | AudioRecorderPage Play action only displays the saved path; no playback implementation is connected. |
| SM-FE-04 | P1 | INCOMPLETE | Import picker offers Markdown (.md), but AppConstants/document datasource only extract PDF/TXT and treat other types as empty content. |
| SM-FE-05 | P1 | INCOMPLETE | Existing audio files are not selectable through the visible Home → Import Documents flow; Audio Recorder records new audio but does not import/transcribe arbitrary audio files. |
| SM-FE-06 | P1 | INCOMPLETE | The Settings “Clear All Data” path leaves the recordings directory and SharedPreferences values; the confirmation promises broader deletion. |
| SM-FE-07 | P2 | INCOMPLETE | Notebook deletion removes the notebook record but does not delete/reassign notes linked to that notebook. |
| SM-FE-08 | P2 | UNVERIFIED | Responsive behavior, keyboard/navigation, screen reader semantics, focus order, contrast and large-text support have not been tested. |

## UI state and user feedback

The code includes loading, empty and error patterns on several screens, but they are not consistently driven by one state model. Import processing uses snackbars and page-local status; chat reports errors in the conversation; settings can silently fall back to a non-loading state after an exception. No complete state-by-state screen audit or screenshot review was performed.

## Recommended frontend direction

1. Keep a single owner for each BLoC and inject stateful dependencies consistently.
2. Route imports through one repository/use-case pipeline with typed import outcomes and explicit unsupported-format errors.
3. Do not show an active Play action unless an audio player is available.
4. Align file picker extensions with actual parser capability.
5. Give clear-all and deletion actions a complete, testable lifecycle contract.
6. Model readiness per capability; do not imply all AI services are ready because the app shell opened.
7. Run Flutter widget tests and manual usability checks on small Android phones, large text, landscape and TalkBack.

## Evidence reviewed

`lib/main.dart`, `lib/core/di/injection.dart`, `lib/presentation/pages/*`, `lib/presentation/bloc/*`, `lib/data/datasources/document_local_datasource.dart`, `lib/data/repositories/document_repository_impl.dart`, `lib/data/objectbox_store.dart`, `lib/core/constants/app_constants.dart`.

## Limitations

This is a source-based review of the inspected screens and flows. No Flutter analyze, widget tests, screenshots, manual accessibility checks or runtime interactions were performed.