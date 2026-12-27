# API and Integration Audit — Smriti

## API inventory

| Integration | Route / interface | Purpose | Status |
|---|---|---|---|
| OpenAI | POST api.openai.com/v1/chat/completions | Optional BYOK generation | Implemented in source; not called during audit |
| Anthropic | POST api.anthropic.com/v1/messages | Optional BYOK generation | Implemented in source; not called during audit |
| Google | POST generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent | Optional BYOK generation | Implemented in source; not called during audit |
| Hugging Face | Three mutable resolve/main GGUF download URLs | Model download | Partial; placeholder hashes bypass integrity verification |
| Android MethodChannel | com.smriti.app/tts | Text-to-speech | Source integration present; device behavior untested |
| Android MethodChannel/EventChannel | com.smriti.app/stt and com.smriti.app/stt_events | Live speech recognition | Source integration present; offline locality unverified |
| Android JNI | LlamaBridge native methods | Native LLM bridge | Stub; no llama.cpp inference |
| ML Kit | Flutter plugin | Image text recognition | Source integration present; script coverage partial |
| Syncfusion PDF | Flutter package | Selectable PDF extraction | Source integration present; scanned pages not OCR'd |

## Contract and security observations

- API keys are retrieved from FlutterSecureStorage and attached to outbound provider requests.
- RAG prompt construction includes document excerpts; cloud provider selection therefore transmits document content.
- Provider error responses are reduced to HTTP status messages; malformed JSON and provider-specific rate-limit behavior require tests.
- No explicit provider request budget, per-provider cost ceiling or usage display was verified.
- Model download integrity is not enforced when the configured checksum equals sha256_placeholder.
- No server API, webhook, OAuth callback or backend authentication route was found.

## Required improvements

- Define typed provider request/response models and contract tests.
- Pin provider model IDs and handle deprecation/rate limits explicitly.
- Add request cancellation, retry policy with backoff and bounded timeouts.
- Make local/cloud provider selection a consent boundary.
- Pin model artifacts to immutable revisions and enforce SHA-256 and expected file size.
- Test platform channels on real devices and make platform capability unavailable states explicit.

## Limitations

No provider API credentials were read or used. No outbound request, webhook test or live model download was performed.