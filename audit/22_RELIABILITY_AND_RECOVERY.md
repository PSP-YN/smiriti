# Reliability and Recovery Review — Smriti

## Reliability posture

The product is intended to work offline, so local service failures, file-system/database consistency and model availability are the primary reliability concerns. No SLO, crash-rate or recovery evidence was found.

## Findings

1. AppInitializer catches exceptions inside OCR, embedding and LLM task closures. Those closures can return normally, causing the outer initializer to mark the step successful even when the capability did not initialize.
2. Model downloads use a temporary file and support cancellation, but placeholder checksums skip integrity verification; expected byte size is not enforced before rename.
3. Import copies the source file before extraction and database writes. A process interruption can leave orphan files or incomplete records.
4. Document and notebook deletion are not complete cascades.
5. Clear All Data omits the recordings directory and ordinary SharedPreferences keys.
6. Error handling often catches exceptions and displays a first-line message, but no structured recovery workflow or diagnostic bundle was verified.
7. No backup/restore or database migration recovery test exists in the recorded evidence.

## Recovery design

- Track import/download states with durable operation IDs and cleanup journals.
- Verify file size and SHA-256 before promoting temporary model files.
- Make document deletion idempotent and reconcile filesystem/database state on startup.
- Distinguish optional service unavailable from app initialization failure.
- Provide safe model retry, storage-space checks and cancellation.
- Implement export/backup and restore tests before promising data recovery.
- Make Clear All Data report each storage area removed and any residual OS-managed data.

## Required tests

Crash at every import/download stage; cancel downloads; corrupt model artifacts; fill device storage; terminate during indexing; delete while queries are active; migrate database versions; restore from backup; clear all and verify no residual app-owned content.

## Status

No fault-injection, crash recovery, backup/restore, migration or device reliability test was run.