# PHASE 04 — Backend and Services

## Objective
Keep local-first modular client architecture and make service boundaries testable.

## Tasks
- Introduce use cases for import, index, query, export and deletion.
- Define typed interfaces for OCR, embeddings, local LLM and remote providers.
- Add structured errors, cancellation and bounded retries.
- Keep remote provider mode separate and opt-in.
- Do not add first-party backend unless customer evidence requires sync/team capability.

## Acceptance
Domain tests can run without UI or ObjectBox; provider contracts are validated; no hidden cloud egress.

## Status
OPEN.