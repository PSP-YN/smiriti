# PHASE 01 — Critical Fixes

## Objective
Remove misleading capability states and release/security blockers.

## Tasks
- Replace simulated local AI status with explicit NOT AVAILABLE until runtime is real.
- Correct README, onboarding and privacy copy.
- Remove or disable fake audio transcription/playback controls.
- Make model hash/size validation fail closed.
- Fix release signing fallback to debug.
- Fix Markdown import mismatch and Devanagari recognizer mapping.

## Acceptance
No core capability is advertised as working unless it passes an end-to-end test. Release builds cannot silently use debug signing.

## Status
OPEN — audit only; no implementation authorized.