# Original Idea and Product-Claim Review — Smriti

## Product thesis
A private, local-first “second memory” on a phone: import personal documents and recordings, search the resulting knowledge base, and ask questions with traceable citations without requiring a hosted document service.

## README claims versus inspected implementation
| Claim | Source-review result |
|---|---|
| 100% offline AI inference | Not supported. Local LLM path is simulated; cloud provider mode exists and sends prompt/context excerpts externally when selected. |
| Local semantic search | Not fully supported. The TFLite model is expected at a local path but is not part of the downloader catalogue or repository assets; retrieval falls back to keyword search if embeddings are unavailable. |
| Cited AI answers | Retrieval metadata and citation objects exist, but local answer generation is canned, citation correctness and claim-level support are not verified. |
| Audio transcription with Whisper | Not implemented in inspected source. The service creates placeholder segments/text and the Android file-transcription channel returns a fixed placeholder. |
| PDF, image and audio import | Partial. Selectable PDF/text and image OCR paths exist; scanned-PDF OCR fallback and real audio transcription are absent. Video extensions route into the audio placeholder rather than extracting a video soundtrack. |
| Encryption of user content | Not established. API keys/settings use platform secure storage, but imported document files and ObjectBox data have no application-level encryption in the inspected implementation. |
| Biometric/PIN lock | Code paths exist; no adversarial lockout, recovery, or device acceptance test was run. |

## Product-positioning correction
Position this as an early local-first document-management prototype until on-device inference, retrieval, transcription, data-at-rest protection and citation validation pass acceptance tests. Do not market the current main branch as a functioning local AI assistant or claim all processing is offline.