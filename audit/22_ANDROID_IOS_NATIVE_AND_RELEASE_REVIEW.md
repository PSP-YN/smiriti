# Android, iOS and Release Engineering Review — Smriti

**Snapshot:** `main` at `390d12dae002d0a4780c0cbfe0e7be9ce1709430`  
**Scope:** Static inspection of native bridge, manifests, Gradle configuration, iOS metadata and workflow definitions. No build or device test was run.

## Android native integration

### LLM bridge — NOT IMPLEMENTED

- `android/app/src/main/cpp/llama_bridge.cpp` stores a model path in a stub context and returns a hard-coded simulated response from `nativePredict`.
- No llama.cpp source, submodule, or prebuilt runtime is present in the repository tree.
- `CMakeLists.txt` explicitly describes a stub and leaves the actual llama.cpp build commented out.
- `LlamaBridge.kt` loads a library and declares JNI methods, but the inspected Flutter `LLMService` uses its own Dart FFI path with TODO/commented function lookups.
- The Dart FFI path's `_initContext` waits 500 ms and logs initialization; generation calls `_simulateGeneration`. The Kotlin bridge is not wired into this Dart service.

**Verdict:** Local LLM inference is NOT IMPLEMENTED end-to-end. The app must not claim working on-device LLM inference.

### Speech and text-to-speech

- MainActivity exposes TTS and live SpeechRecognizer channels.
- The file transcription method returns a fixed placeholder map; it does not transcribe file audio.
- Live SpeechRecognizer is created without explicit enforcement of Android's on-device recognizer API. Offline behavior therefore cannot be guaranteed across devices and recognition providers.
- No real-device airplane-mode test or network capture was performed.

**Verdict:** TTS/live speech integration is PARTIALLY IMPLEMENTED at source level; offline guarantee and device behavior are UNVERIFIED. File transcription is NOT IMPLEMENTED.

### Manifest and transport

Positive controls observed:
- `android:allowBackup=false`
- `android:usesCleartextTraffic=false`
- Network security configuration denies cleartext traffic and uses system trust anchors.
- Camera, microphone, biometric and legacy storage permissions are declared.

These declarations do not establish secure data-at-rest encryption, least-privilege behavior at runtime, or actual network privacy.

## Android release configuration

- Release signing uses `key.properties` or a set of environment variables when configured.
- If neither is available, Gradle selects the debug signing configuration for the release build.
- This fallback is unsafe for release governance: a release-labelled artifact may be built with a debug key rather than fail closed.
- `key.properties.example` contains placeholders and is not itself a secret.
- No release APK/AAB was built, inspected or installed.

**Required gate:** release build must fail when production signing is not configured; verify signing certificate fingerprint and artifact provenance before distribution.

## iOS

- Standard Flutter Runner project and iOS privacy manifest are present.
- Info.plist contains camera, photo-library, microphone and Face ID usage descriptions.
- `PrivacyInfo.xcprivacy` declares no tracking and no collected data, while app code includes optional BYOK cloud provider calls. The privacy disclosures must be reconciled with actual user-selected data flows and platform declarations.
- No equivalent iOS llama.cpp runtime integration or bundled model runtime was found in the inspected tree.
- No Xcode archive, signing, simulator, TestFlight or physical-device test was performed.

## CI/CD

- Android workflow defines formatting, analysis, tests, Android APK/AAB builds and artifact upload.
- iOS workflow defines Flutter tests and an unsigned iOS build on macOS.
- Workflow YAML presence is configuration evidence only; it does not prove the workflows are enabled, executed or passing.
- No workflow was triggered or enabled during this audit. This respects the portfolio's no-Actions/no-unexpected-billing constraint.

## Release status

| Gate | Status |
|---|---|
| Android compilation | UNVERIFIED |
| Android production signing | BROKEN by debug fallback policy |
| Android app installation | UNVERIFIED |
| Android native LLM | NOT IMPLEMENTED |
| Android live speech | PARTIALLY IMPLEMENTED; offline guarantee UNVERIFIED |
| Audio file transcription | NOT IMPLEMENTED |
| iOS compilation/archive | UNVERIFIED |
| iOS signing/distribution | UNVERIFIED |
| CI workflow execution | NOT RUN |
| Store privacy declarations | INCOMPLETE / requires review |

## Evidence reviewed

- `android/app/src/main/kotlin/com/smriti/app/smriti/MainActivity.kt`
- `android/app/src/main/kotlin/com/smriti/app/smriti/LlamaBridge.kt`
- `android/app/src/main/cpp/llama_bridge.cpp`
- `android/app/src/main/cpp/CMakeLists.txt`
- `android/app/build.gradle.kts`
- `android/app/src/main/AndroidManifest.xml`
- `android/app/src/main/res/xml/network_security_config.xml`
- `android/key.properties.example`
- `ios/Runner/Info.plist`
- `ios/Runner/PrivacyInfo.xcprivacy`
- `.github/workflows/android.yml`
- `.github/workflows/ios.yml`
- `DEPLOYMENT.md`

## Exit criteria

1. Real native model runtime loads a pinned model and performs inference from Flutter without placeholder responses.
2. File transcription uses a real, documented on-device model or is removed from product claims.
3. Airplane-mode and network-capture tests prove local-only behavior.
4. Release signing fails closed without a production signing key.
5. Android and iOS build, install, upgrade, permission and crash tests pass on declared supported devices.
6. Privacy manifests, store disclosures and in-app privacy copy match observed behavior.

## Online source and workflow re-verification — 28 December 2026

See [CONTINUATION_PLATFORM_REVIEW_2026-12-28.md](./evidence/CONTINUATION_PLATFORM_REVIEW_2026-12-28.md) for detailed paths and findings.

- Confirmed the Dart LLM service still uses simulated generation; native C++ is a JNI stub and is not connected to the Dart FFI service.
- Confirmed both workflow metadata endpoints report `active`; the queried run list was empty. No workflow was executed. Do not equate active workflow configuration with successful CI.
- Confirmed Android release signing falls back to debug signing when production signing is not configured. Release build must fail closed. Android official guidance: https://developer.android.com/studio/publish/app-signing.
- Reconfirmed that iOS Runner scaffolding and privacy manifest exist, but build/signing and actual privacy disclosures remain unverified.


## Build toolchain and iOS target continuation — 28 December 2026

- Android plugin configuration: AGP 9.3.1, Kotlin Gradle plugin 2.4.20, Gradle wrapper 9.5.0. Official compatibility documentation places AGP 9.3 at Gradle 9.5 minimum and Kotlin 2.4.20 within supported ranges for these versions. Configuration appears compatible on paper; no build was run.
- iOS deployment target mismatch: `ios/Podfile` specifies iOS 15.5; `Runner.xcodeproj/project.pbxproj` contains 15.0 deployment settings. Align these values before release and verify the resulting build.
- R8/ProGuard has broad keep rules for Flutter, AndroidX, ObjectBox, ML Kit, TFLite and networking packages. Measure release size and review rule necessity; obfuscation is not a tamper-resistance control.

Detailed evidence: [build/license continuation](./evidence/CONTINUATION_BUILD_LICENSE_REVIEW_2026-12-28.md).
## Native platform deep-dive continuation — 28 December 2026

See [CONTINUATION_NATIVE_PLATFORM_DEEP_DIVE_2026-12-28.md](./evidence/CONTINUATION_NATIVE_PLATFORM_DEEP_DIVE_2026-12-28.md).

- Re-read the current Android CMake/JNI/Kotlin bridge and confirmed the native code only stores a path, returns canned text and hard-coded Gemma metadata; it does not load weights or run inference. The JNI context is process-global and free ignores the passed context pointer.
- Confirmed Android `transcribeFile` returns a fixed placeholder, while generic SpeechRecognizer is not constrained to on-device recognition. Offline speech behavior remains unverified.
- Reviewed iOS project build settings, Podfile, empty RunnerTests, AppDelegate/SceneDelegate and privacy manifest. RunnerTests has no assertions; privacy manifest declares an empty collected-data array that must be reconciled with optional cloud-provider data flows.
- Reconfirmed Android release workflow can upload release-labelled artifacts while Gradle falls back to debug signing. No workflow or build was run.
- Reviewed `pubspec.yaml`: `record_platform_interface` is pinned via dependency override to 1.0.2; rationale and compatibility evidence are missing. Dart guidance warns overrides can break dependency compatibility; do not change without tracing constraints and testing.
- No application source/configuration/test files were changed. Audit remains PARTIAL / NOT COMPLETE.
