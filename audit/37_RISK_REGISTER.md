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

## Additional product-flow risks — 28 December 2026

| ID | Risk | Likelihood | Impact | Priority | Mitigation |
|---|---|---|---|---|---|
| SM-R15 | Clear All Data leaves recordings and SharedPreferences | Certain in inspected cleanup code | High | P1 | Include all data roots/preferences in an idempotent deletion workflow and verify after restart. |
| SM-R16 | Audio recorder advertises playback but does not play | Certain in inspected code | Medium | P2 | Implement playback or remove the dead control. |
| SM-R17 | Placeholder audio transcript is stored/indexed as source content | Certain when audio path is used | High | P1 | Block placeholder/error text from persistence, search, RAG and citations. |
| SM-R18 | Cloud provider can be selected without point-of-selection data-egress consent | Certain in inspected settings path | High | P1 | Explicit provider-specific consent before switching or transmitting. |
| SM-R19 | PIN gate remains after biometric app-lock toggle is disabled | Certain when PIN exists | Medium | P1 | Unify lock policy and settings state machine. |
| SM-R20 | Markdown import picker accepts unsupported type | Certain in inspected constants/dispatch | Medium | P2 | Implement extraction or remove MD from picker. |
| SM-R21 | Large/malformed document can consume unbounded parse memory/resources | Plausible from source path; exploitability untested | High | P1 | File/page/decoded-image limits, bounded parsing and cancellation. |

See [product-flow continuation evidence](./evidence/CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md).


## Data model and capability risks — 28 December 2026

| ID | Risk | Likelihood | Impact | Priority | Mitigation |
|---|---|---|---|---|---|
| SM-R22 | Parser/OCR/audio error markers are stored/indexed as user source text | Certain for non-empty error results in inspected flow | High | P1 | Use typed extraction results and index only validated content. |
| SM-R23 | Notebook/document deletion leaves orphaned linked notes | Certain in inspected delete methods | Medium/High | P1 | Implement explicit cascade/reassignment and integrity tests. |
| SM-R24 | Filesystem and ObjectBox operations can partially fail without cross-store recovery | Plausible from code path | Medium/High | P1 | Idempotent workflow, transaction/compensation and reconciliation. |
| SM-R25 | Summarization fallback is misrepresented as semantic summary | Certain when fallback path is used | Medium | P2 | Label as keyword/extractive preview or disable. |
| SM-R26 | Chat history fixed to a single hard-coded session | Certain in inspected code | Low/Medium | P3 | Keep as explicit MVP scope or add conversation/session model. |

See [product-flow continuation](./evidence/CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md).


## Licensing and platform build risks — 28 December 2026

| ID | Risk | Likelihood | Impact | Priority | Mitigation |
|---|---|---|---|---|---|
| SM-R27 | README asserts MIT but repository has no root license file and GitHub metadata license is null | Certain from repository metadata/tree | High commercial/legal | P1 | Confirm ownership and add explicit approved license; verify all third-party/model rights. |
| SM-R28 | iOS Podfile and Xcode project minimum deployment targets disagree (15.5 vs 15.0) | Certain from configuration | Medium | P1 | Align deployment targets and compile/test supported iOS matrix. |
| SM-R29 | 164-package lockfile lacks SBOM/license/advisory evidence | Certain from current audit artifacts | Medium/High | P1 | Generate SBOM, package license report and dependency advisory scan. |


## Native platform continuation risks — 28 December 2026

| ID | Risk | Likelihood | Impact | Priority | Mitigation |
|---|---|---|---|---|---|
| SM-R30 | Android JNI bridge is a global stub returning canned output and hard-coded model metadata, not real inference | Certain in inspected code | Critical product integrity | P0 | Integrate a real model runtime with per-instance context ownership or remove inference claims. |
| SM-R31 | Android file transcription endpoint returns placeholder text; generic speech recognizer may use a remote service | Certain placeholder / offline behavior unverified | High privacy and data integrity | P1 | Reject unsupported file transcription; explicitly test/require on-device recognition for offline mode. |
| SM-R32 | iOS privacy manifest's empty collected-data declaration may not reflect optional cloud AI data flows | Declaration mismatch requires formal classification | High compliance | P1 | Inventory SDK and first-party flows; reconcile privacy manifest, App Store answers and consent. |
| SM-R33 | iOS RunnerTests target contains no meaningful tests | Certain from source | Medium quality/release confidence | P2 | Add platform launch, permissions, storage and integration tests. |
| SM-R34 | `record_platform_interface` dependency override lacks documented rationale/compatibility evidence | Certain from manifest | Medium compatibility | P2 | Trace dependency constraints and add regression evidence before retaining/updating override. |

See [native platform deep-dive evidence](./evidence/CONTINUATION_NATIVE_PLATFORM_DEEP_DIVE_2026-12-28.md).



## CI and chat-state continuation risks — 28 December 2026

| ID | Risk | Likelihood | Impact | Priority | Mitigation |
|---|---|---|---|---|---|
| SM-R35 | Android workflow references a secret directly in step `if:`; GitHub Actions documentation disallows secrets in `if` conditionals | Certain from workflow source and official docs; runtime not triggered | High CI/release reliability | P1 | Move secret to job/step environment and use `env` in condition; validate workflow and enforce release-signing fail-closed gate. |
| SM-R36 | Chat history loader decodes stored source JSON without a guarded parse path; malformed persisted JSON can abort history loading | Plausible from code; corruption not reproduced | Medium reliability | P2 | Validate/parse each row defensively, preserve recoverable messages, report corrupt rows and add malformed-persistence tests. |

Official CI syntax reference: https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#example-using-secrets.

## Accessibility and theme risks — 28 December 2026

| ID | Risk | Likelihood | Impact | Priority | Mitigation |
|---|---|---|---|---|---|
| SM-R37 | Several source-defined light/dark theme text combinations fall below WCAG AA normal-text contrast thresholds | Certain for listed color-token pairs; rendered coverage not established | Medium accessibility | P1 | Adjust foreground tokens and verify all rendered states against WCAG 2.2 SC 1.4.3. |
| SM-R38 | Shared animation/button widgets may restart delays or lack explicit semantics/reduced-motion handling | Source-observed; runtime impact unverified | Medium accessibility/usability | P2 | Use lifecycle-safe animation controllers, semantic button controls and reduced-motion support; test with TalkBack/VoiceOver. |

See [theme/accessibility evidence](./evidence/CONTINUATION_THEME_ACCESSIBILITY_REVIEW_2026-12-28.md).