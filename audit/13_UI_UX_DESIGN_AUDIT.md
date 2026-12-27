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