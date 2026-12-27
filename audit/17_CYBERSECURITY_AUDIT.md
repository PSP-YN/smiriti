# Cybersecurity Audit — Smriti

**Scope:** static review of selected main-branch security, persistence, model, import and provider files. This is not a penetration test or device assessment.

## Positive controls observed
- Android manifest sets allowBackup=false and usesCleartextTraffic=false.
- Android network security configuration disallows cleartext traffic and uses system certificate trust roots.
- API keys are stored through FlutterSecureStorage with Android encrypted shared preferences / iOS Keychain configuration.
- App-private document storage is used rather than a public shared directory.
- UUID-based document filenames avoid using raw original filenames as the sole path identity.

## Findings
| ID | Severity | Finding |
|---|---|---|
| SM-SEC-01 | High | Imported document files are copied directly into application documents storage; no application-level file encryption is visible. |
| SM-SEC-02 | High | ObjectBox database holds document metadata, extracted chunks, notes and chat messages without an application-level encrypted database layer in inspected code. |
| SM-SEC-03 | High | Local LLM and audio interfaces return simulated content while UI / product description presents real AI workflows; correctness and user trust risk. |
| SM-SEC-04 | High | Remote BYOK mode transmits the assembled RAG prompt, which includes retrieved document excerpts, to third-party APIs. The broad “data never leaves device” statements are inconsistent with this behavior. |
| SM-SEC-05 | High | No checksum is enforced for listed GGUF downloads because model entries use the literal sha256_placeholder value; mutable remote model URLs are not pinned to an immutable artifact revision. |
| SM-SEC-06 | Medium | PIN hashing uses 10,000 rounds of SHA-256 with salt and the inspected flow has no failed-attempt delay/lockout. Use a purpose-built password KDF and throttling. |
| SM-SEC-07 | Medium | Deleting a document removes the file and document/chunks but does not visibly cascade to extracted-text notes created by ImageCapturePage. |
| SM-SEC-08 | Medium | Model initialisation failures are swallowed inside AppInitializer task wrappers, allowing an overall success state to conceal missing AI capability. |
| SM-SEC-09 | Medium | Live Android SpeechRecognizer is used without explicit on-device recognizer enforcement; the app cannot guarantee that live speech stays local on every device/provider. |
| SM-SEC-10 | Medium | Release builds may fall back to the debug signing config when no release signing config exists. CI can still attempt to package release-labelled artifacts. |
| SM-SEC-11 | Low/Medium | Logs and error responses should be reviewed for local file paths, filenames, prompts and provider response leakage before a public release. |

## Threat scenarios to test
- Physical device compromise or backup/restore exposes plaintext document/database contents.
- User selects cloud provider without understanding that retrieved passages are sent with the prompt.
- An untrusted or compromised model download replaces weights without an integrity check.
- Malicious/oversized PDF or image stresses parsers, memory or disk.
- PIN guessing or lock bypass via app lifecycle / resume / error handling.
- Document removal leaves a secondary extracted-text copy discoverable in notes or search.
- Prompt injection embedded in documents manipulates model output or tool behavior.

## Required actions
Prioritise encrypted persistence and deletion, model artifact integrity, provider-consent UX, PIN throttling, file/parser resource limits and release-signing enforcement. Test on rooted/non-rooted Android devices and iOS builds as applicable.

No exploit, code execution, secret rotation, penetration test or real-device security test was performed. No credentials were read or changed by this audit.

## Online source continuation — 28 December 2026

Additional source evidence and finding IDs are recorded in [CONTINUATION_PLATFORM_REVIEW_2026-12-28.md](./evidence/CONTINUATION_PLATFORM_REVIEW_2026-12-28.md).

- **SM-SEC-12 (Medium):** custom 10,000-round salted SHA-256 PIN derivation is used; inspected splash verification has no attempt counter, progressive delay or lockout. Replace with a reviewed password KDF and a deliberate retry policy.
- **SM-SEC-13 (Medium / verification gap):** a 32-byte secure-storage key is created, but its presence does not prove files and ObjectBox records are encrypted with it. The inspected document/database path remains plaintext absent a demonstrated encryption layer.
- Reconfirmed **SM-SEC-05**: all three GGUF entries use `sha256_placeholder`, causing checksum verification to be skipped.
- Reconfirmed **SM-SEC-04**: remote provider requests receive RAG prompts assembled with retrieved document chunks.

No penetration test, runtime test, credential access or device inspection was performed.


## Product-flow security continuation — 28 December 2026

- **SM-SEC-14 (High):** Clear All Data leaves the `recordings/` directory and ordinary SharedPreferences values. This is a data-remanence and misleading-deletion issue; the secure-storage and ObjectBox clearing calls do not cover those paths.
- **SM-SEC-15 (High):** Audio transcription returns non-empty placeholder text; datasource treats it as extracted text and the import page indexes it and creates a note. This creates integrity/provenance risk: fabricated output can be treated as user-source evidence.
- **SM-SEC-16 (High):** Settings switches active cloud provider without a point-of-selection consent dialog explaining that queries and retrieved excerpts are sent to a third party.
- **SM-SEC-17 (Medium):** file import path has no explicit maximum size/page/decompression budget in the reviewed path; PDF parsing reads the entire file into memory. Resource-exhaustion exploitability is untested.

See [product-flow continuation](./evidence/CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md). No file fuzzing, forensic deletion test or runtime exploit was performed.
