# Smriti — Audit Executive Summary

**Audit date:** 27 December 2026 (Asia/Kolkata)  
**Assessment status:** PARTIAL — detailed source review of selected core application paths; not a complete engineering or production audit.  
**Portfolio score:** 46/100 (revised from preliminary 60/100). See the central [portfolio startup ranking](https://github.com/PSP-YN/PSP-YN/blob/main/audit/PORTFOLIO_STARTUP_RANKING.md).

## Product thesis
Offline-first mobile document notebook intended to import PDFs, text, images and audio, search locally and answer questions with document/page citations.

## Executive finding
The product concept addresses a real personal knowledge-management need, but the inspected main-branch implementation does not yet substantiate the core local-AI claims:
- Local LLM inference is simulated in Dart; the Android C++ bridge also returns a canned response and does not load/run llama.cpp.
- EmbeddingService expects a TFLite model that is not offered in ModelManager's download catalogue, so semantic retrieval is not deliverable through the shipped app flow.
- Audio transcription is placeholder output; live Android speech recognition is not explicitly forced to an on-device recognizer.
- Scanned PDFs do not receive a rasterisation/OCR fallback.
- Imported documents and ObjectBox records have no application-level encryption visible in the inspected path; document deletion can leave a separate extracted-text note.
- The policy/README offline claims conflict with optional BYOK cloud calls that transmit retrieved document excerpts.
- Citation confidence is heuristic and unvalidated; model download checksums are placeholders.
- The Android release configuration can fall back to debug signing.

## Commercial assessment
The generic offline document-chat category has established competitors. No paid customer, retention, user research, revenue or willingness-to-pay evidence was found. A narrower professional use case may be explored only after local inference, privacy, citations and deletion are reliable. Do not prioritise further UI or broad feature expansion yet.

## Immediate release gates
1. Real local inference and a pinned, integrity-verified embedding model, both tested in airplane mode.
2. Actual transcription or removal of audio transcription claims; scanned-PDF OCR.
3. Encrypted document/database storage and complete deletion cascades.
4. Truthful local/cloud/speech privacy disclosure and explicit consent.
5. Measured retrieval/citation quality, device performance and robust error handling.
6. Dependency/model licensing evidence, a root license and strict release signing.

## Evidence and limitations
- Inspected current repository tree: 149 non-audit blob files plus 94 audit Markdown files (243 blobs total); nine Dart test files found.
- The complete 94-document audit set is indexed in [audit/INDEX.md](./INDEX.md), including the numbered reports and supporting architecture, security, testing, business and implementation artifacts.
- No Flutter tests, static analysis, Android/iOS build, device installation, network capture, penetration test, release-signature check or customer validation was performed.
- GitHub remote APIs cannot reveal laptop-local dirty files, ignored files, unpushed commits or local-only branches.
- No application source, secrets, user data, deployment, release or Actions configuration was changed by this audit.

## Audit completion verdict
**NOT COMPLETE.** This source-based review does not establish end-to-end functionality, legal licensing compliance or production readiness.