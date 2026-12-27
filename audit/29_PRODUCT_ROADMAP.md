# Product Roadmap — Smriti

## Phase 0 — Re-establish truth (P0)
- Remove or clearly label simulated LLM and audio outputs.
- Correct README and in-app privacy claims to separate local-only, cloud BYOK and platform speech behavior.
- Stop treating missing model files as normal “AI ready” states; display explicit unavailable/fallback status.
- Fail release builds if release signing is not configured.

## Phase 1 — Make one vertical workflow real
- Select Android as the first supported platform.
- Integrate one real, pinned, supported GGUF runtime and one small model; validate native loading and actual token inference.
- Integrate one pinned embedding model with its exact tokenizer and integrity-checked download.
- Deliver PDF/TXT/image ingestion, including scanned-PDF OCR, then real RAG and page-accurate citations.
- Add a 100–300 document/query gold corpus with retrieval and citation regression tests.
- Implement cascade deletion, encrypted document/database storage, model/download integrity and PIN throttling.

## Phase 2 — Reliability and differentiation
- Add verified local audio transcription and timestamped citations only after Whisper/runtime/device testing.
- Support additional scripts, file formats and iOS only with validated extraction/model paths.
- Measure performance on low-, mid- and high-memory phones; gate models by RAM/storage/thermal data.
- Add an explicit cloud provider mode with per-request consent and transparent privacy disclosure.

## Phase 3 — Paid validation
- Select one narrow paying user group (e.g. privacy-sensitive professionals with recurring technical or compliance document libraries), not generic “everyone who reads PDFs”.
- Observe real workflows, quantify time saved and evaluate existing alternatives.
- Run a pilot with a measurable outcome; test pricing only after repeat usage and trust requirements are met.
- Do not build account sync, teams, agents or a broad subscription feature set before at least three independent paying pilots.

## Stop / consolidate criteria
If the product cannot deliver reliable private local RAG on supported commodity phones, or if target users will not pay after a hands-on pilot, keep it as a personal/open-source prototype or consolidate reusable RAG components into another portfolio product rather than funding a second generic document-chat app.