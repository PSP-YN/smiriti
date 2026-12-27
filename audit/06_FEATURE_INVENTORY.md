# Feature Inventory — Smriti

Status labels are based on inspected source, not runtime acceptance.

| Feature | Status | Evidence / limitation |
|---|---|---|
| Flutter app shell, light/dark themes, onboarding | Implemented in source; runtime untested | Main app, theme and onboarding screens exist. |
| Local document metadata and ObjectBox entities | Implemented in source; runtime untested | Documents, chunks, notes, notebooks and chat entities/store exist. |
| Import PDFs and text | Partial | PDF selectable-text extraction and TXT extraction exist; scanned PDF fallback is missing. |
| Import photos / image OCR | Partial | ML Kit image path exists; language coverage and OCR result confidence need validation. |
| Devanagari OCR | Not implemented as claimed | The Devanagari enum routes to the default Latin recognizer. |
| Audio file transcription | Stubbed | Six generated placeholder segments, static text, and zero confidence; no Whisper inference. |
| Live speech recognition | Platform-dependent / not guaranteed offline | Android SpeechRecognizer is invoked without an explicit on-device recognizer requirement. |
| Audio recorder playback | Incomplete | Play action shows the saved path in a snackbar; no playback engine is wired. |
| Video indexing | Not implemented | Video extensions call the audio-transcription placeholder; no soundtrack extraction. |
| Embedding model download | Missing in app flow | EmbeddingService expects all-minilm-l6-v2-q.tflite, but ModelManager only lists three GGUF models. |
| Semantic vector retrieval | Not verified / generally unavailable without external model file | Embedding code exists, but model artifact and correct model/tokenizer contract are not delivered through the app. |
| Keyword retrieval | Implemented in source; quality untested | Simple lowercase substring matching over every chunk. |
| Local LLM inference | Stubbed | Dart LLMService uses simulated generation; native Android bridge returns canned text and does not load llama.cpp. |
| Remote BYOK LLM | Implemented in source; live API calls untested | OpenAI, Anthropic and Google request adapters send prompts with retrieved excerpts. |
| Citation records | Partial | Source document/page/chunk citations are generated; relevance/confidence are heuristic, not calibrated or checked against answer claims. |
| Biometric/PIN app lock | Partial | Secure storage and startup check paths exist; no lockout/backoff or full acceptance tests. |
| Encrypted document/database storage | Missing at application layer | Imported files and ObjectBox store are written under app documents storage without an encryption wrapper. |
| Delete document | Partial | File, ObjectBox document and chunks are removed; a separately created extracted-text note may remain. |
| Android release build | Configured, not verified | Gradle build file exists; fallback may use debug signing when release signing is absent. |
| iOS release / local inference | Scaffold only / unverified | iOS project files exist; local llama.cpp integration was not found in inspected source. |

## Product-flow continuation — 28 December 2026

| Feature | Updated status | New source evidence |
|---|---|---|
| Audio recording playback | NOT IMPLEMENTED | Play action only displays the file path in a snackbar; no playback engine is called. |
| Audio file import | NOT IMPLEMENTED end-to-end | Import picker accepts PDF/TXT/MD and images; audio recorder writes a separate file but does not submit it to the document/RAG pipeline. |
| Audio transcript indexing | BROKEN / simulated | Audio datasource persists the transcription service's non-empty placeholder text as extracted content; import flow indexes that text and creates a note from it. |
| Clear All Data | PARTIAL / BROKEN | Deletes ObjectBox, secure storage, documents and model directories, but leaves `recordings/` and ordinary SharedPreferences values. |
| Cloud provider consent | INCOMPLETE | Settings changes active provider directly without a point-of-selection consent/data-flow confirmation. |
| PIN/app-lock toggle | INCONSISTENT | Turning biometric app lock off leaves a configured PIN enforced by SplashPage's separate PIN-presence branch. |
| Markdown import | NOT IMPLEMENTED | Picker permits `.md`, but AppConstants.documentExtensions excludes `md`; datasource does not extract it. |


### Further data/summarization findings — 28 December 2026

- Extraction failure/no-content strings can be stored as notes and indexed as document content: BROKEN data-provenance behavior.
- Notebook deletion does not cascade to notes linked by notebookId; document deletion does not cascade to the derived extracted-text note.
- Summarize fallback is keyword-frequency plus raw excerpt/original text, not semantic summarization. Local LLM summarization remains simulated.
- Chat history is a single hard-coded `default_session`, not a multi-conversation feature.
- Datasource `saveDocumentChunks` is a no-op while indexing is performed directly by the repository through RAGOrchestrator.

See [product-flow continuation](./evidence/CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md).
