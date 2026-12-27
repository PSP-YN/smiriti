# Evidence — File Inventory

**Repository snapshot:** PSP-YN/smiriti main, recursive tree SHA 5e18a527853ae53809501e0f850653704e0d0f06, captured at commit e2f06bd706c502bbfab8672f92ae84c993dd9d95 before the evidence refresh.  
**Tree result:** 149 application files (blob entries); 94 audit Markdown files; 243 blob entries total at 27 December 2026.

## Main evidence groups
- Documentation: README.md, DEPLOYMENT.md, SETUP_GUIDE.md, SECURITY.md, CHANGELOG.md, CONTRIBUTING.md.
- Flutter manifest/config: pubspec.yaml, pubspec.lock, analysis_options.yaml.
- Application shell: lib/main.dart, core DI, theme, constants and initialization.
- AI/retrieval: lib/domain/services/rag_orchestrator.dart, core/services/llm_service.dart, remote_llm_service.dart, embedding_service.dart, model_manager.dart.
- Import: lib/data/datasources/document_local_datasource.dart, core/services/ocr_service.dart, audio_transcription_service.dart.
- Persistence/security: lib/data/objectbox_store.dart, data/models/*, core/services/secure_storage_service.dart.
- UI: lib/presentation/pages/*, BLoC components.
- Android: manifest, network security config, MainActivity.kt, LlamaBridge.kt, CMakeLists.txt, llama_bridge.cpp, Gradle config.
- iOS: Runner project, plist, AppDelegate, tests and asset catalog.
- CI: .github/workflows/android.yml and ios.yml.
- Tests: nine files under test/.

## Files not found in inspected tree
- Root LICENSE or LICENSE.md.
- Actual llama.cpp source/submodule or prebuilt llama native library.
- Bundled GGUF, TFLite embedding or Whisper model weights.
- A dedicated Android/iOS offline inference integration that passes native model acceptance.

The captured recursive tree contains 325 entries: 149 non-audit application/documentation/configuration blobs and 94 audit Markdown blobs. The inventory is remote default-branch evidence only; not a local working-tree or full dependency SBOM.

## New remote snapshot — 27 December 2026

After the continuation source-review report was added, the verified `main` commit was `cd2d89ae7e3e5d8d72883dadedb7fb22eee20215`, with recursive tree SHA `d8e503a23ef4c941a7f4c62cabcf79fb248fadc5`:

- 326 tree entries.
- 244 blobs total.
- 149 non-audit blobs (unchanged from the previous source snapshot).
- 95 audit Markdown files (one new continuation review).
- No application source/configuration/test files were changed by the audit-document addition.
