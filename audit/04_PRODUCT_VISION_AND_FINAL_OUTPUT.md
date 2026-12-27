# Product Vision and Final Output — Smriti

## Recommended product identity

A trustworthy, offline-first personal document knowledge base for Android, with local search and cited question answering over user-selected documents.

## Core value proposition

Find answers inside a user's own documents without requiring routine cloud upload, while showing the exact source document and page that supports each answer.

## MVP boundaries

### Must deliver
- Import PDF and TXT reliably.
- OCR image files and scanned PDF pages for a declared set of scripts.
- Store source files and extracted content securely.
- Build searchable chunks using one pinned embedding model.
- Run one real, supported local LLM on declared Android hardware.
- Return citations with source/page references and abstain when evidence is absent.
- Delete source and every derived representation completely.
- Work end-to-end in airplane mode.

### Defer
- Audio transcription and video understanding.
- iOS parity.
- Cloud AI providers.
- Cross-device sync, accounts, teams and sharing.
- Agents, automatic actions and complex knowledge graphs.
- Broad file-format support.

## Target user journey

1. Install and read an accurate privacy statement.
2. Select a supported local model based on measured device capability.
3. Import a PDF/TXT/image.
4. See extraction/indexing progress and any page-level errors.
5. Ask a question scoped to selected documents.
6. Receive an answer with clickable document/page citations.
7. Inspect source excerpts and report incorrect citations.
8. Export or delete a document, with derived notes/chunks removed consistently.

## Final deliverable definition

A signed Android application with verified offline inference, pinned model artifacts, encrypted local data, complete deletion, tested citations, measured performance and clear limitations. A successful UI demo alone does not meet this definition.

## Product boundaries

Do not attempt to become a general-purpose assistant, cloud drive, collaborative workspace, note-taking platform, meeting transcription suite and agent framework simultaneously. The first release should prove one narrow, reliable document Q&A workflow.