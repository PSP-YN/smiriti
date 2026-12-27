# Backend Architecture — Smriti

## Current classification

No first-party server backend. The application is a local-first mobile client. ObjectBox and files are local. Optional BYOK requests are sent directly from the app to third-party LLM providers.

## Target

Retain no-server architecture for MVP. Define client-side interfaces for local inference, embeddings, extraction and remote providers. Do not introduce a backend until a validated requirement for sync, team sharing, remote administration or billing exists.

## Future backend boundary

If sync is ever introduced, treat it as a separate system with explicit identity, device enrollment, end-to-end encryption, conflict resolution, retention, deletion and incident-response design. No credentials or documents should be uploaded by default.

## Status

Current no-backend architecture is intentional and reasonable for MVP; local AI execution and security are not complete.