# Native Platform Deep-Dive Continuation — Smriti

**Review date:** 2026-12-28 (Asia/Kolkata)  
**Branch:** `main`  
**Method:** GitHub online integration only; static source/configuration review. No local machine, Desktop Commander, build, test, workflow, device or release was used.

## Scope

Reviewed the current Android manifest, network security config, FileProvider paths, CMake/JNI implementation, Kotlin LlamaBridge and MainActivity; Android app Gradle/signing, Gradle properties and key template; iOS Info.plist, privacy manifest, AppDelegate, SceneDelegate, Podfile, Xcode project, release/debug xcconfigs and placeholder RunnerTests; pubspec.yaml and Android/iOS workflow YAML.

## Confirmed findings

### SM-PLAT-03 — Android native LLM JNI bridge is a simulation, not an inference runtime
**Severity:** Critical product blocker | **Status:** CONFIRMED FROM SOURCE

- `CMakeLists.txt` explicitly calls the implementation a stub and leaves both llama.cpp integration options commented out.
- `llama_bridge.cpp` stores only a path and a boolean in a process-global `LlamaContext`; it does not open or parse the model file, allocate a llama model/context, tokenize, evaluate or decode.
- `nativePredict` returns a fixed simulated string and includes a truncated echo of the prompt. It ignores `contextPtr`, `maxTokens`, `temperature` and `topP` for actual generation.
- `nativeGetModelInfo` returns hard-coded Gemma metadata regardless of the actual file or model.
- `nativeFree` resets the process-global context without validating that the supplied pointer is the active context. Multiple bridge instances would not have independent context ownership.
- `LlamaBridge.kt` catches native library load failure but the public interface cannot perform real inference even when the stub library loads. Dart's active LLM service uses a separate simulated path.

**Impact:** neither the Dart route nor the JNI route implements real on-device LLM inference. A model path or “initialized” flag is not evidence that model weights were loaded.

### SM-PLAT-04 — Android file transcription endpoint explicitly returns placeholder text
**Severity:** High | **Status:** CONFIRMED FROM SOURCE

`MainActivity.kt` handles `transcribeFile` by returning a fixed message, confidence 0.0 and language `en`; its own comment states Android SpeechRecognizer is live-microphone-only. This endpoint does not decode or transcribe an audio file. The separate Dart audio transcription service is also a simulation, as recorded in SM-AI-05.

### SM-PLAT-05 — Android live speech does not establish offline processing
**Severity:** Medium / privacy verification gap | **Status:** CONFIRMED LIMITATION

The app calls the generic `SpeechRecognizer.createSpeechRecognizer(this)` and starts the platform recognizer. The source does not require an on-device recognizer or check on-device recognition availability before claiming local processing. Platform recognizer implementations may depend on installed services and network. Offline behavior remains unverified; the app must not promise that this path is always on-device.

### SM-PLAT-06 — iOS native test target contains no assertions or app behavior tests
**Severity:** Low / test coverage gap | **Status:** CONFIRMED FROM SOURCE

`ios/RunnerTests/RunnerTests.swift` contains a single empty example test with only a comment. It does not exercise Flutter startup, permissions, native channels, persistence, model inference, privacy, signing or release behavior. No Xcode test was run.

### SM-PLAT-07 — iOS privacy manifest declares no collected data; app data-flow disclosure needs reconciliation
**Severity:** High privacy/compliance review | **Status:** DECLARATION CONFLICT / LEGAL CLASSIFICATION NOT DETERMINED

`PrivacyInfo.xcprivacy` sets tracking false and an empty `NSPrivacyCollectedDataTypes` array. The application includes optional BYOK provider requests that can send user prompts and retrieved document excerpts to third-party AI services. Whether and how this is classified for Apple's privacy reporting depends on actual collection, linkage, purpose and SDK behavior; the current empty declaration must not be assumed correct without a complete data inventory and review. Reconcile App Store privacy answers, privacy policy, in-app consent and manifest with the real enabled data flows.

### SM-PLAT-08 — Android release CI can package release artifacts with debug signing
**Severity:** High | **Status:** CONFIRMED CONFIGURATION RISK

Android workflow builds release APK/AAB regardless of whether a production keystore is configured. The app Gradle script falls back to the debug signing config if release credentials are absent. Workflow uploads these artifacts as release outputs. The workflow also does not assert the certificate fingerprint before artifact upload. No workflow was run and no artifact was generated.

### SM-PLAT-09 — Dependency override is a compatibility risk requiring justification
**Severity:** Medium | **Status:** CONFIRMED CONFIGURATION

`pubspec.yaml` overrides `record_platform_interface` to exactly `1.0.2`. Dart's official package guidance warns dependency overrides can select versions outside a dependency's declared supported range and can break the application. The reason and compatibility evidence for this override are not documented in the manifest. Do not remove or upgrade it blindly; inspect the dependency constraint chain and run tests in an authorized environment before changing it.

## Positive controls observed

- Android `allowBackup=false`, `usesCleartextTraffic=false`, and network security configuration deny cleartext traffic.
- FileProvider is non-exported and only exposes app-private `documents/` and cache paths.
- Android key template contains placeholders and instructs maintainers not to commit the real key file.
- iOS Info.plist includes purpose strings for camera, photo library, microphone and Face ID.
- iOS Runner AppDelegate and SceneDelegate are standard Flutter scaffolding. Their presence alone does not establish full native feature parity.

## Required actions

1. Replace JNI/Dart simulations with a real, pinned and integrity-verified runtime or remove unsupported local-inference claims.
2. Do not persist placeholder file-transcription results; expose unsupported file transcription as a typed capability error.
3. Verify platform speech behavior with airplane-mode/network capture and use an explicit on-device recognizer when offline operation is required.
4. Make release signing fail closed; require keystore, alias and passwords; verify the expected certificate fingerprint before upload.
5. Complete an Apple privacy data inventory across first-party code and SDKs; reconcile the manifest, App Store answers, privacy policy and cloud-provider consent.
6. Add meaningful iOS tests for launch, permission handling, persistence, native integrations and release configuration.
7. Document why the record platform-interface override exists, which package requires it, and the regression evidence that justifies retaining it.

## Evidence boundary

Static source/configuration review only. No native code compiled, no model loaded, no speech recognition exercised, no Apple privacy submission assessed, no package solver executed, no tests run, no CI workflow triggered, and no release artifact inspected. Audit remains **PARTIAL / NOT COMPLETE**.


### SM-CI-01 — Android signing step uses secrets directly in an `if` expression
**Severity:** High CI reliability blocker | **Status:** CONFIRMED AGAINST OFFICIAL WORKFLOW SYNTAX

`.github/workflows/android.yml` sets the keystore decode step condition to `${{ secrets.ANDROID_KEYSTORE_BASE64 != '' }}`. GitHub's official Actions documentation explicitly states that secrets cannot be directly referenced in `if:` conditionals; it recommends mapping the secret to a job-level environment variable and testing the `env` context instead. This means the conditional is invalid under the documented workflow syntax and can prevent the workflow from being accepted/executed as intended. The workflow was not triggered, so no runtime error log was collected. The workflow also has a separate release-signing fallback risk (SM-PLAT-08). See https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#example-using-secrets.

**Required:** map the secret into a narrowly scoped environment variable, use `if: env.<name> != ''`, avoid exposing its value, and add a release gate that fails if a production key is missing. Validate through a user-authorized CI run before claiming fixed.