# Documentation and Developer Experience Review — Smriti

## Documentation present

- README.md
- SETUP_GUIDE.md
- DEPLOYMENT.md
- SECURITY.md
- CONTRIBUTING.md
- CODE_OF_CONDUCT.md
- CHANGELOG.md
- audit/ documentation

## Material inconsistencies

1. README describes fully working offline LLM inference, semantic search and Whisper transcription, while the inspected code contains simulation/stub paths and a missing embedding model download.
2. README says all data stays on-device and no data leaves the phone; optional BYOK cloud mode sends query plus retrieved excerpts, and Android speech locality is not guaranteed.
3. SETUP_GUIDE describes cloud mode and local model choices, but its device-RAM guidance is not enforced by the model download eligibility method.
4. README lists MiniLM and Whisper as downloadable models; ModelManager only lists three GGUF LLMs.
5. README claims MIT commercial permission without a root license file.
6. README/Setup list broad import support, but Markdown is selectable yet not parsed; visible UI does not expose a complete audio-file import workflow.
7. CHANGELOG contains no historical release entries and directs history to Git commits.

## Developer experience gaps

- No documented supported device/OS matrix.
- No model hash/provenance manifest or exact download instructions for the embedding/Whisper models.
- No troubleshooting guide for model load failures, storage pressure, OCR scripts or offline speech.
- No reproducible benchmark corpus or test execution report.
- No architecture decision records were found before this audit pack.

## Recommended documentation standard

Keep README limited to verified capabilities. Separate current status from roadmap. Document supported device tiers, model licenses/hashes, local/cloud data flows, build/signing, migrations, troubleshooting and test evidence. Treat every release claim as an acceptance-gated statement.

## Status

Static documentation review only. No docs build, link checker, fresh setup on a clean machine or contributor onboarding test was run.

## License/build documentation continuation — 28 December 2026

- README claims MIT and “free for personal and commercial use”, but no root LICENSE file exists and GitHub API metadata has `license: null`. This is a direct documentation/legal identity mismatch.
- README's feature claims are inconsistent with code (offline-only, audio import/transcription, semantic model download) as documented in the platform/product-flow reports.
- pubspec.lock contains 164 resolved package entries but no SBOM or license inventory.
- iOS Podfile/Xcode deployment target mismatch (15.5 vs 15.0) should be resolved and documented in supported platform requirements.

See [build/license continuation](./evidence/CONTINUATION_BUILD_LICENSE_REVIEW_2026-12-28.md).
