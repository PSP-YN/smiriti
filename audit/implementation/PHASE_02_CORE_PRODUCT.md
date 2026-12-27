# PHASE 02 — Core Product

## Objective
Deliver one complete vertical slice: import PDF/TXT/image → index → ask → cite.

## Tasks
- Define supported file types and limits.
- Implement robust extraction and scanned PDF OCR.
- Implement chunking and metadata validation.
- Integrate a real local LLM runtime and one model.
- Integrate a pinned embedding model/tokenizer.
- Implement retrieval with calibrated ranking and abstention.
- Validate every answer citation.

## Acceptance
Golden corpus passes in airplane mode; unsupported questions abstain; all citations resolve to source/page.

## Status
OPEN.