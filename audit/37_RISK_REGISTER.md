# Risk Register — Smriti

| ID | Risk | Likelihood | Impact | Priority | Mitigation |
|---|---|---|---|---|---|
| SM-R01 | Simulated local LLM is misrepresented as real inference | Certain in inspected code | Critical | P0 | Integrate a real runtime or remove AI claim; end-to-end airplane-mode acceptance. |
| SM-R02 | Embedding model unavailable in download flow | High | High | P0 | Pin/download/verify model and tokenizer; test deterministic embeddings. |
| SM-R03 | Audio transcription is placeholder output | Certain in inspected code | High | P0 | Integrate actual on-device STT or remove feature and data claims. |
| SM-R04 | User content unencrypted in files/ObjectBox | High | Critical | P1 | Encrypted at-rest storage, key lifecycle and forensic review. |
| SM-R05 | Cloud AI and speech processing contradict offline/privacy claims | High | High | P0 | Mode-specific consent, truthful policy and network tests. |
| SM-R06 | Deletion leaves extracted text in notes or other artefacts | Medium/High | High | P1 | Referential ownership and atomic cascade delete. |
| SM-R07 | Model downloads are not integrity verified | High | High | P1 | Immutable model revisions, real SHA-256 and publisher/model provenance. |
| SM-R08 | Retrieval scores/citations imply unsupported confidence | High | High | P1 | Evaluate retrieval and claim-level citation; remove pseudo-confidence. |
| SM-R09 | PIN brute force lacks backoff/lockout | Medium | Medium/High | P1 | Strong KDF, attempt throttling, reset recovery and tests. |
| SM-R10 | Debug signing can produce release-labelled artifacts | Medium | High | P1 | Require release signing and verify certificate fingerprint. |
| SM-R11 | iOS/local inference capability not implemented | High | Medium/High | P2 | Limit supported platform claims or complete platform runtime. |
| SM-R12 | Dependency/model licence incompatibility with commercial use | Medium | High | P1 | SBOM, package/model notices and confirmed entitlements. |
| SM-R13 | PDF/image/audio parser resource exhaustion | Medium | High | P1 | File size limits, isolate parsing, cancellation, crash/recovery tests. |
| SM-R14 | Market is crowded and no buyer/pilot is verified | High | High | P2 | Narrow segment, competitive test and paid pilot gates. |

## Residual risk
Unquantified until dynamic security, privacy, device, licensing and customer tests are completed. This register is a source-review planning artefact, not a statement that each exploit or impact has been reproduced.