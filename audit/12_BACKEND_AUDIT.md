# Backend and Application-Service Audit — Smriti

**Architecture classification:** Local-first mobile client with on-device persistence and optional direct-to-provider LLM calls. No first-party application server was found in the inspected repository.

## Backend boundary

The repository has no dedicated server runtime, server-side API router, application database service, job queue, webhook receiver, account service or multi-tenant backend. Core application logic runs inside the Flutter process. ObjectBox is embedded/local. Optional cloud LLM requests are sent directly from the client to OpenAI, Anthropic or Google using user-supplied API keys.

This is not a defect by itself for a privacy-first offline mobile product. A server should not be added unless a validated product requirement needs sync, team sharing, remote management or billing.

## Client-side service modules

| Module | Purpose | Status |
|---|---|---|
| DocumentLocalDataSource | Copy/import files, extract content and persist document metadata | PARTIALLY COMPLETE |
| DocumentRepositoryImpl | Expose document operations and call RAG indexing | PARTIALLY COMPLETE |
| RAGOrchestrator | Chunk, retrieve, assemble context and return citation objects | PARTIALLY COMPLETE; quality unverified |
| LLMService | Local generation facade | BROKEN as local inference; simulation path |
| RemoteLLMService | Direct BYOK provider adapters | Implemented in source; live API calls not tested |
| ModelManager | Download and manage GGUF files | PARTIALLY COMPLETE; integrity and capability gates absent |
| EmbeddingService | TFLite embedding inference | INCOMPLETE; model unavailable through catalogue |
| OCRService | Image preprocessing and ML Kit recognition | PARTIALLY COMPLETE; script wiring gaps |
| AudioTranscriptionService | Audio transcription facade | NOT IMPLEMENTED; simulation |
| SecureStorageService | API keys, PIN and biometric integration | PARTIALLY COMPLETE; security validation outstanding |

## API and integration surface

- OpenAI Chat Completions endpoint, model string `gpt-4o-mini`.
- Anthropic Messages endpoint, model string `claude-3-5-sonnet-20241022`.
- Google Generative Language endpoint, model string `gemini-2.0-flash`.
- Hugging Face model download URLs for three GGUF model entries.
- Android platform MethodChannel/EventChannel for TTS and live speech recognition.
- Android native JNI methods for the stub llama bridge.
- ML Kit, Syncfusion PDF, ObjectBox and platform secure storage integrations.

No external endpoint was called during the audit. Provider availability, current model identifiers, API quotas, response compatibility and billing behavior are UNVERIFIED.

## Backend/security observations

- BYOK API keys are stored using FlutterSecureStorage configuration.
- Retrieved document excerpts are included in prompts for remote providers when cloud mode is selected.
- There is no server-side user identity or authorization layer because the product has no account backend.
- The direct-client design places API usage and provider billing on the user's own provider key.
- Network timeout and HTTP error handling exist but require malformed-response, quota, cancellation and retry tests.
- No central server telemetry or remote crash reporting was identified in inspected paths.

## Recommended architecture

Retain a modular monolithic Flutter client and local database. Do not add microservices. Define service interfaces and capability contracts so local inference, embedding, OCR, audio and remote providers can be tested independently. If future sync is validated, design it as an opt-in, end-to-end encrypted sync service with explicit threat model and conflict handling.

## Verification gaps

No live provider calls, server penetration test, API contract test, load test or cost measurement was performed. This audit does not certify any provider integration as operational.