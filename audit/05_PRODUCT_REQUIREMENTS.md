# Product Requirements — Smriti

**Requirement status:** Proposed acceptance baseline. Current implementation status is documented separately in 06/07 and must not be inferred from these target requirements.

## Functional requirements

| ID | Requirement | Priority | Acceptance evidence |
|---|---|---|---|
| SM-PR-01 | Import supported PDF/TXT/image files with size/type validation | P1 | Parser corpus passes; unsupported formats rejected clearly |
| SM-PR-02 | Extract selectable PDF text and OCR scanned pages | P1 | Page-level extraction report and OCR metrics |
| SM-PR-03 | Index chunks with a pinned embedding model/tokenizer | P1 | Deterministic model/hash and embedding tests |
| SM-PR-04 | Perform real local LLM inference | P1 | Airplane-mode acceptance on declared devices |
| SM-PR-05 | Return source/page citations for every supported answer | P1 | Citation precision/recall and unsupported-query tests |
| SM-PR-06 | Abstain when documents do not support an answer | P1 | Negative/contradictory corpus tests |
| SM-PR-07 | Delete documents and all derived data | P1 | Forensic deletion test across DB/files/notes/cache |
| SM-PR-08 | Provide explicit local/cloud mode disclosure | P1 | UX and network-capture tests |
| SM-PR-09 | Report model/device capability and failures honestly | P1 | Missing model/OOM/unsupported-device tests |
| SM-PR-10 | Provide accessible import, chat and settings flows | P2 | TalkBack/large text/contrast acceptance |
| SM-PR-11 | Export user notes and chat | P2 | Export round-trip and privacy tests |

## Non-functional requirements

- Privacy: local mode must not transmit document content.
- Security: encrypt sensitive stored content and protect model artifacts with verified hashes.
- Reliability: recover from interrupted imports, downloads and app termination.
- Performance: publish supported device tiers and measured latency/RAM/storage.
- Accessibility: key flows usable with platform screen readers and large text.
- Maintainability: one repository pipeline, typed errors and testable service interfaces.
- Cost: core local workflow must not require a paid backend or subscription.

## Explicit exclusions for MVP

No account system, server-side multi-tenancy, collaboration, agentic tool execution, cloud sync, or video processing unless customer validation changes the product scope.