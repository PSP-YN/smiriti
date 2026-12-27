# Database and Data Architecture Audit — Smriti

**Database:** ObjectBox embedded local store.  
**Scope:** Static review of entity declarations and ObjectBoxStore access methods. No database was opened or mutated during this audit.

## Data entities observed

- ObjectBoxDocument — imported document metadata, path, type, timestamps, page count, optional thumbnail and notebook identifier.
- ObjectBoxChunk — document ID, content, page number, position, timestamps and optional embedding bytes.
- ObjectBoxNote — note ID, title/content, timestamps and optional notebook ID.
- ObjectBoxNotebook — notebook ID, name, description and creation time.
- ObjectBoxChatMessage — session ID, message, role, timestamp, optional source JSON and confidence.

ObjectBox-generated model and binding files are committed. The repository uses string identifiers to associate notes/chunks/documents/notebooks; the inspected store operations do not implement transactional referential cascades.

## Confirmed findings

| ID | Severity | Finding |
|---|---|---|
| SM-DB-01 | High | ObjectBox persistence has no application-level encryption wrapper visible in the inspected initialization path. |
| SM-DB-02 | High | Deleting a document removes document metadata and chunks but can leave a separate note containing extracted text. |
| SM-DB-03 | Medium | Deleting a notebook removes only the notebook record; linked notes remain orphaned. |
| SM-DB-04 | Medium | Clear All Data clears ObjectBox boxes and selected directories but leaves recordings and SharedPreferences state in the inspected UI path. |
| SM-DB-05 | Medium | Chat messages are stored in one hard-coded `default_session`; multi-user/account separation is not applicable today but multiple profiles/workspaces are not modeled. |
| SM-DB-06 | Unverified | Indexes, query plans, large-store performance and migration compatibility were not tested. |

## Existing access patterns

The store provides CRUD methods for documents, chunks, notes, chat messages and notebooks. Query builders are closed after retrieval. Deletion is implemented as separate operations rather than a single transaction spanning source files, document records, chunks and extracted-text notes.

## Proposed target data lifecycle

- Establish one canonical document aggregate and ownership model.
- Store source file, extracted text, chunks, thumbnails and notes with explicit parent identifiers.
- Make delete operations idempotent and transactional where supported; use a recoverable deletion journal for file-system/database coordination.
- Decide whether notebook deletion should cascade, reassign notes or require user choice; encode that policy explicitly.
- Encrypt sensitive source files and database content at rest; document key generation, rotation, backup and recovery.
- Make clear-all cover ObjectBox, documents, recordings, models, temporary files, caches and relevant preferences, with a final verification report.
- Add schema migration tests and versioned backups before changing entity definitions.

## Proposed ERD (logical)

```mermaid
erDiagram
  NOTEBOOK ||--o{ NOTE : contains
  NOTEBOOK ||--o{ DOCUMENT : groups
  DOCUMENT ||--o{ CHUNK : indexes
  CHAT_SESSION ||--o{ CHAT_MESSAGE : contains
  DOCUMENT ||--o{ CITATION : referenced_by
  CHUNK ||--o{ CITATION : supports
```

This is a proposed logical model, not a claim that the current ObjectBox schema has all these relations.

## Required tests

- Import and re-import duplicate files; verify identity and deduplication behavior.
- Crash between file copy and metadata write; recover orphan files/rows.
- Delete document and verify source, chunks, note copies, thumbnails and citations.
- Delete notebook and verify chosen note policy.
- Clear all and verify every directory, ObjectBox box and preference.
- Migrate existing stores between app versions.
- Test large stores, query latency and storage pressure.
- Verify encryption at rest and backup/restore behavior on Android and iOS.

## Limitations

No schema migration, database query, storage benchmark, device forensic test or data mutation was performed. Index/constraint behavior requires generated model inspection and runtime tests.