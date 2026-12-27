# Security Remediation Plan — Smriti

## P0 — Before describing the app as private local AI
1. Replace simulated local LLM path with real runtime or remove claims.
2. Correct privacy messaging and add explicit cloud consent.
3. Pin model revisions and enforce SHA-256 plus expected file size.
4. Remove unsupported speech/audio offline claims.

## P1 — Before public release
1. Encrypt source documents and ObjectBox content at rest.
2. Implement a suitable PIN KDF and failed-attempt throttling.
3. Make document, notebook and clear-all deletion complete and verifiable.
4. Add parser size/type limits and robust cancellation.
5. Treat imported text as untrusted prompt content and evaluate injection handling.
6. Fail Android release builds without production signing.
7. Verify permissions, logs, network boundaries and platform storage behavior.

## P2 — Operational maturity
- Dependency/model SBOM and vulnerability monitoring.
- Incident response and security contact process.
- Backup/restore threat model.
- Device compatibility/security regression suite.

## Verification gates

Every remediation needs a linked test, observed result, affected version/commit and reviewer. No remediation is complete merely because code exists.