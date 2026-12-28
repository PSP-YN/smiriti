# UI/UX Design Audit — Smriti

## Current experience

The app exposes onboarding, splash, home, chat, import, audio recorder, note editor, notebook detail, summarize, settings, model download and privacy screens. Material widgets and light/dark themes provide a conventional mobile structure.

## Major UX issues

1. Onboarding says all data stays on-device and all AI is local, while the app also supports optional cloud providers and Android platform speech recognition whose locality is not guaranteed.
2. Model settings can present local model choices even though local generation is simulated and the embedding model is absent from the download catalogue.
3. Audio recorder displays a Play action that does not play the recording.
4. Markdown is selectable in the import picker but is not extracted by the datasource.
5. Clear All Data confirmation promises broader cleanup than the implementation performs.
6. AI initialization failures are swallowed inside step callbacks, so the splash progress can overstate capability readiness.
7. Notebook deletion can leave notes with a deleted notebookId.

## Recommended design principles

- Truthful capability states: Ready, Download required, Unsupported, Failed, Cloud selected.
- Distinct local-only and cloud modes with clear provider and data-flow disclosure.
- Import preview with file type, extraction status, page count and unsupported-content warnings.
- Citation-first answer layout: answer, sources, page, excerpt and confidence methodology (only if calibrated).
- Destructive actions must enumerate exactly what will be deleted and verify completion.
- Consistent empty, loading, partial, offline, permission-denied and failure states.
- No controls for functionality that is not implemented.

## Proposed visual system

Keep Material 3 as the baseline. Define semantic color tokens for surface, primary, error and success; consistent spacing and type scale; accessible touch targets; responsive layouts; visible focus and screen-reader labels. Avoid a redesign until core task flows are reliable.

## Screen acceptance outline

| Screen | Required states |
|---|---|
| Onboarding | truthful local/cloud description; accessible page navigation |
| Home | empty/library/search/loading/error |
| Import | permission, unsupported type, extraction progress, partial failure, success |
| Chat | no documents, no matches, answer with citations, abstention, model unavailable, provider consent |
| Models | download, verify, activate, cancel, hash failure, insufficient device resources |
| Settings | key visibility, local/cloud selection, app lock, complete delete confirmation |
| Recorder | permission, recording, saved, playback, delete, failure |

## Verification

No screenshot review, user study, accessibility scan, TalkBack/VoiceOver test, contrast measurement or device-size test was performed.

## Product-flow recheck — 28 December 2026

- **Audio playback is a dead control:** the Play button calls a method that only shows the saved path in a snackbar. Implement playback or remove the control.
- **Clear All Data is not complete:** the confirmation says settings will be deleted, but the cleanup omits `recordings/` and SharedPreferences. Explain exact scope and verify deletion.
- **Privacy copy is internally contradictory:** the same policy first promises that no data is ever transmitted, then documents cloud BYOK transmission. Settings/onboarding also repeat absolute offline claims.
- **Provider selection lacks just-in-time consent:** Settings writes the active provider immediately without explaining the future prompt/document-excerpt egress.
- **Audio import is not connected to the library:** recorder files are stored separately and are not submitted to document indexing; the document picker excludes audio.
- **App lock control is inconsistent:** disabling biometric app lock does not disable an existing PIN gate at startup.

Detailed file evidence: [CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md](./evidence/CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md).


## Theme contrast continuation — 28 December 2026

- Static color-token review identified several normal-text combinations below 4.5:1, including light primary gold on the light surface (2.17:1), light secondary on light surface (4.26:1), light bodySmall (4.41:1), dark bodySmall (3.82:1) and dark input hint (3.40:1).
- Shared animation widgets also need lifecycle-safe delays, explicit button semantics and reduced-motion support review.
- See [theme/accessibility evidence](./evidence/CONTINUATION_THEME_ACCESSIBILITY_REVIEW_2026-12-28.md). No rendered-screen or assistive-technology test was performed.