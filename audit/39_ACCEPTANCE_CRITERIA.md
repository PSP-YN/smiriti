# Acceptance Criteria — Smriti

The following criteria are proposed release gates. None are claimed as passed.

## Functional
- Import PDF/TXT and supported image formats with clear unsupported-format rejection.
- Scanned PDF OCR returns page-indexed text for the declared supported scripts.
- Real local LLM and embedding model load from pinned, hash-verified artifacts.
- Airplane-mode workflow supports import, indexing, retrieval and answer generation.
- Every answer claim is linked to relevant document/page evidence or explicitly abstains.
- Audio/video claims are removed unless a real on-device pipeline passes tests.
- Document/notebook deletion follows explicit ownership policy and removes all derived content.
- Clear All Data verifies removal of files, recordings, database rows, models, preferences and caches.

## Security and privacy
- Local-only mode produces no document-content network egress.
- Cloud mode requires explicit consent and shows provider/data categories.
- Source files and database are encrypted at rest with documented key lifecycle.
- PIN/biometric lock passes lifecycle and brute-force tests.
- Model downloads reject hash mismatch, wrong size and untrusted artifacts.
- Release signing fails closed without production signing configuration.

## Quality and compatibility
- Unit/integration/widget tests cover import, extraction, retrieval, citations, deletion, privacy, app lock and error recovery.
- Flutter format/analyze/tests pass on pinned SDK.
- Android release build and install/upgrade pass on declared device matrix.
- iOS support is either verified or clearly excluded from the release.
- TalkBack, large text, contrast and keyboard/focus checks pass.
- Performance budgets for start, import, query latency, RAM, storage, battery and thermal are measured and published.

## Commercial
- One target segment selected through customer discovery.
- Three independent paid pilots or paid continuations completed.
- Measurable customer outcome and repeat usage demonstrated.
- License and privacy/legal review completed.

## Status

All criteria remain OPEN or UNVERIFIED until execution evidence is recorded.

## Accessibility acceptance gate — 28 December 2026

- Verify all normal text, placeholders and interactive text against WCAG 2.2 SC 1.4.3 (minimum 4.5:1; qualifying large text 3:1) in both themes and all interaction states.
- Validate semantic roles/labels, focus order, TalkBack/VoiceOver, 200% text scaling and reduced-motion behavior on supported devices.
- Current source-token calculations show contrast failures; acceptance remains NOT MET until corrected and retested. Evidence: [theme/accessibility review](./evidence/CONTINUATION_THEME_ACCESSIBILITY_REVIEW_2026-12-28.md).