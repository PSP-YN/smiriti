# Infrastructure Architecture — Smriti

## Current

No first-party cloud backend, database, compute, DNS, reverse proxy, serverless functions or infrastructure-as-code were identified. Model files are downloaded from Hugging Face; optional remote inference calls external provider APIs. CI workflow files exist but were not run.

## Target

For MVP, maintain a no-server mobile deployment. Publish immutable model artifacts with signed metadata and verified hashes. Keep local mode free of document-content network egress. Define backup/export and release signing.

## Future

Any sync backend must be opt-in and end-to-end encrypted. Do not add cloud storage or account infrastructure without validated demand.

## Status

Infrastructure source review only. No cloud accounts, bills, DNS, monitoring or deployment resources were inspected.