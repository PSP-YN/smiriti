# Evidence — File Inventory

**Repository snapshot:** PSP-YN/smiriti main, recursive tree SHA 38b7be86121d0224f4c1661c2f1c5c6089a6ac12.  
**Tree result:** 150 files (blob entries) inspected at 27 December 2026.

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

The inventory is remote default-branch evidence only; not a local working-tree or full dependency SBOM.