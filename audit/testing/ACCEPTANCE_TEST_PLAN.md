# Acceptance Test Plan — Smriti

## Test groups

1. Unit: chunking, tokenization, KDF, parser adapters, model metadata and typed errors.
2. Integration: file import → extraction → chunking → embedding → ObjectBox persistence.
3. RAG: retrieval metrics, citations, abstention, contradictory documents and injection corpus.
4. Runtime: real model load, inference, cancellation, OOM and airplane-mode behavior.
5. Privacy: local-mode network capture; cloud-mode explicit disclosure and destination verification.
6. Data lifecycle: delete document, delete notebook, clear all, crash recovery and backup/restore.
7. Platform: Android speech/TTS, camera, permissions, supported ABIs and iOS capability declaration.
8. Release: strict signing, reproducible build, artifact scan and install/upgrade.
9. Accessibility: TalkBack, large text, focus, contrast and touch target.

## Exit criteria

No P0/P1 release blocker remains open. All commands, device/OS versions, model hashes, test counts, failures and limitations are recorded. No test is considered passed without execution evidence.