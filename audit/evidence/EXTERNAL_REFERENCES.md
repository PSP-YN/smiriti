# External Reference Register — Smriti

This register records URLs already referenced by the repository or existing audit documents. Links and current vendor terms were not re-verified during this continuation.

## Repository and project documentation
- Smriti repository: https://github.com/PSP-YN/smiriti
- AnythingLLM Mobile documentation: https://docs.anythingllm.com/mobile/overview
- LocalRAG! listing: https://play.google.com/store/apps/details?id=app.localrag
- Anvit listing: https://play.google.com/store/apps/details?id=com.likhith.anvit

## Model hosting URLs observed in ModelManager
- Gemma 2B Q4: https://huggingface.co/lmstudio-community/gemma-2b-GGUF/resolve/main/gemma-2b-Q4_K_M.gguf
- Llama 3.2 1B Q4: https://huggingface.co/bartowski/Llama-3.2-1B-Instruct-GGUF/resolve/main/Llama-3.2-1B-Instruct-Q4_K_M.gguf
- Phi-3 Mini Q4: https://huggingface.co/bartowski/Phi-3-mini-4k-instruct-GGUF/resolve/main/Phi-3-mini-4k-instruct-Q4_K_M.gguf

These are mutable resolve/main URLs. They are not pinned artifacts and their licenses/hashes were not verified.

## Vendor/platform integrations identified in source
- OpenAI API: https://platform.openai.com/docs/api-reference/chat
- Anthropic API: https://docs.anthropic.com/
- Google AI for Developers: https://ai.google.dev/
- Google ML Kit: https://developers.google.com/ml-kit
- Syncfusion Flutter PDF: https://www.syncfusion.com/flutter-widgets/pdf-viewer
- ObjectBox: https://objectbox.io/
- llama.cpp: https://github.com/ggml-org/llama.cpp

## Legal references
India DPDP Act/rules and other jurisdictional requirements require current qualified legal review. No legal interpretation or compliance conclusion is made in this audit.

## Research limitations
No external web research was performed during this continuation. Competitor feature claims and vendor/model license terms are not independently benchmarked or certified. Before launch, verify official current documentation, model cards, licenses, API pricing and app-store policies.

## Official platform guidance checked — 28 December 2026

- Android Developers, [Sign your app](https://developer.android.com/studio/publish/app-signing): debug certificates are insecure by design; release distribution requires the appropriate private signing/upload key. Used to validate the risk of the repository's debug-signing fallback.
- Android Developers, [Build your app from the command line](https://developer.android.com/build/building-cmdline): release signing requires a configured private key and certificate.

These references support the release-signing recommendation only. They do not establish that Smriti has been built, signed or published.

## Online source evidence
- [CONTINUATION_PLATFORM_REVIEW_2026-12-28.md](./CONTINUATION_PLATFORM_REVIEW_2026-12-28.md): remote source paths, model integrity, workflow metadata and privacy findings. GitHub online integration only; no CI run or runtime test.
