# Implementation Task Breakdown — Smriti

This is an audit-derived backlog, not authorization to implement. Tasks are ordered by dependency and release risk.

| ID | Priority | Task | Dependencies | Exit evidence |
|---|---|---|---|---|
| SM-T01 | P0 | Remove false local-AI readiness; expose simulated/stub state clearly | None | UI and docs accurately disclose current capability |
| SM-T02 | P0 | Choose and integrate one real Android llama.cpp runtime | SM-T01, model/license decision | Real inference in airplane mode on declared devices |
| SM-T03 | P0 | Pin and deliver embedding model plus exact tokenizer | Model/license decision | Hash, deterministic embedding and semantic retrieval tests |
| SM-T04 | P0 | Replace audio placeholder or remove transcription claim | Runtime/device decision | Real offline audio corpus passes |
| SM-T05 | P0 | Correct local/cloud/speech privacy disclosures and consent | Data-flow inventory | UX review and network capture pass |
| SM-T06 | P1 | Encrypt source files and database; design key lifecycle | Threat model | At-rest forensic and backup tests |
| SM-T07 | P1 | Implement document/note/notebook deletion cascades | Data model decision | Delete and clear-all verification |
| SM-T08 | P1 | Fail release builds without production signing | Release process | Unsigned release build fails; signed artifact verified |
| SM-T09 | P1 | Add scanned-PDF OCR and fix Devanagari mapping | OCR model/script support | Multilingual PDF/image corpus passes |
| SM-T10 | P1 | Align import UI with supported file types; implement audio import or remove claim | SM-T04, SM-T09 | Import matrix tests pass |
| SM-T11 | P1 | Replace heuristic RAG scoring and citation confidence | SM-T02, SM-T03 | Gold-corpus retrieval/citation metrics |
| SM-T12 | P1 | Add robust integration/widget/security tests | SM-T02–SM-T11 | Test suite and build evidence |
| SM-T13 | P2 | Accessibility, performance and supported device matrix | Stable MVP | TalkBack, large text, memory and thermal acceptance |
| SM-T14 | P2 | Paid-pilot validation for one segment | Stable MVP | Three independent paid pilots/continuations |
| SM-T15 | P3 | Evaluate sync/team features only after repeated customer demand | SM-T14 | Documented customer requirement and security design |

## Release dependency rule

Do not prioritize visual expansion, accounts, cloud sync, agents or video support before SM-T02 through SM-T12 have objective acceptance evidence.

## Product-flow additions — 28 December 2026

| ID | Priority | Task | Dependencies | Exit evidence |
|---|---|---|---|---|
| SM-T16 | P1 | Make Clear All Data remove or explicitly retain every data class; include recordings and preferences | Data inventory | Post-delete file/database/preferences audit and restart test |
| SM-T17 | P1 | Implement audio playback or remove the non-functional Play action | Audio UX decision | Playback, interruption and lifecycle tests |
| SM-T18 | P1 | Wire supported audio import/recordings into a real transcription and indexing pipeline; prevent placeholder text indexing | SM-T04, SM-T10 | Audio corpus test proves transcript provenance and retrieval correctness |
| SM-T19 | P1 | Add point-of-selection cloud provider consent and correct all offline/privacy copy | SM-T05 | Consent UX review and network capture for local/cloud modes |
| SM-T20 | P1 | Make PIN and biometric app-lock state transitions consistent | SM-AUTH-01/02 | Toggle/PIN state matrix and cold-start/resume tests |
| SM-T21 | P1 | Remove Markdown from picker or implement Markdown extraction consistently | Import matrix | MD fixture is parsed, indexed and searchable |
| SM-T22 | P1 | Add import file/page/image size limits and cancellation/resource budgets | Import architecture | Oversized/malformed file tests stay within defined resource limits |
