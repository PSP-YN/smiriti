# Database Architecture — Smriti

## Current persistence

ObjectBox boxes are defined for documents, chunks, notes, notebooks and chat messages. Document/chunk/note/notebook links are represented through string IDs. ObjectBox generated model files are committed.

## Target persistence

Use explicit aggregate ownership:
- Notebook owns notes/documents according to chosen product semantics.
- Document owns source file, extracted pages, chunks, thumbnails and derived metadata.
- Chat session owns messages and citations.
- Deletion policy must be explicit and idempotent.

Encrypt sensitive database and source content at rest. Add schema versioning, migration tests and export/restore. Use transactions for database-side cascades and a recovery journal for coordinated filesystem deletion.

## Risks

Current document deletion can leave extracted notes; notebook deletion leaves linked notes; clear-all omits recordings and preferences; application-level encryption was not observed.

## Status

Current ObjectBox store PARTIALLY IMPLEMENTED; encryption, cascades, migration/recovery and performance are UNVERIFIED.