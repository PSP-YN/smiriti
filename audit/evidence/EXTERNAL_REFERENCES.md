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


## Build toolchain compatibility references — 28 December 2026

- Android Developers, [About the Android Gradle Plugin](https://developer.android.com/build/releases/about-agp): AGP 9.3 requires Gradle 9.5.0. The repository uses AGP 9.3.1 and Gradle 9.5.0.
- Kotlin, [Gradle configuration and compatibility](https://kotlinlang.org/docs/gradle-configure-project.html): Kotlin Gradle plugin 2.4.20–2.4.21 supports Gradle 7.6.3–9.7.0 and AGP 8.5.2–9.3.1. The repository's declared Android version trio is compatible on paper; no build was run.
- Gradle, [9.5.0 release notes](https://docs.gradle.org/9.5.0/release-notes.html): Gradle 9.5.0 release information.

## License/build review evidence
- [CONTINUATION_BUILD_LICENSE_REVIEW_2026-12-28.md](./CONTINUATION_BUILD_LICENSE_REVIEW_2026-12-28.md): root license absence, lockfile inventory, Android version compatibility and iOS deployment target mismatch.


## GitHub Actions secret conditional syntax — 28 December 2026

- GitHub Docs, [Workflow syntax — Example: Using secrets](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#example-using-secrets): secrets cannot be directly referenced in `if:` conditionals; map them to an environment variable and reference `env` in the condition.
- Applied to `.github/workflows/android.yml` step condition using `secrets.ANDROID_KEYSTORE_BASE64`; recorded as SM-CI-01. No workflow execution was performed.


## Accessibility contrast — 28 December 2026

- W3C WAI, [Understanding WCAG 2.2 Success Criterion 1.4.3 — Contrast (Minimum)](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum): normal text requires at least 4.5:1; qualifying large text requires at least 3:1.
- Applied to source-defined theme token combinations in [CONTINUATION_THEME_ACCESSIBILITY_REVIEW_2026-12-28.md](./CONTINUATION_THEME_ACCESSIBILITY_REVIEW_2026-12-28.md).