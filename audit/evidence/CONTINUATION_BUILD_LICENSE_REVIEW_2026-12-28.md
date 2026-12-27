# Build Configuration, Dependency and License Continuation — Smriti

**Review date:** 2026-12-28 (Asia/Kolkata)  
**Repository:** PSP-YN/smiriti  
**Branch:** main  
**Method:** GitHub online integration and official public documentation review. No local build, CI run or package installation was performed.

## 1. Repository license identity

**Finding SM-LIC-01 — README claims MIT but no repository license is declared.**  
**Severity:** High for commercial distribution | **Status:** CONFIRMED

Evidence:
- README.md states: “MIT License — free for personal and commercial use.”
- Recursive repository tree contains no root `LICENSE`, `LICENSE.md`, `LICENSE.txt` or `COPYING` file. Only audit license-review Markdown files exist.
- GitHub repository metadata returns `license: null`.

Impact: the README's MIT assertion is not supported by a repository license file or GitHub's recognized license metadata. Do not treat the code as MIT-licensed or assume commercial redistribution rights until the repository owner adds/clarifies an explicit license and confirms ownership of all code/assets.

## 2. Dependency lockfile and package graph

**Finding SM-DEP-01 — lockfile pins a substantial dependency graph but does not provide a license/SBOM report.**  
**Severity:** Medium | **Status:** CONFIRMED

Evidence:
- `pubspec.lock` exists and contains 164 resolved package entries.
- The lockfile records hosted source, resolved versions and package SHA-256 values.
- It does not provide SPDX license identifiers, a software bill of materials or vulnerability scan results.
- `pubspec.yaml` includes Syncfusion Flutter PDF, ObjectBox, ML Kit, TFLite, flutter_secure_storage, local_auth, record, share_plus and other dependencies.
- Lockfile resolves Syncfusion Flutter PDF/Core to 28.2.12 and ObjectBox packages to 2.5.1; the package constraints in pubspec are broader caret ranges.
- `record_platform_interface` is pinned by a dependency override to 1.0.2.

Impact: dependency reproducibility is improved by the lockfile, but license obligations, transitive package risks and commercial entitlements remain unverified. Syncfusion/ObjectBox and model-hosted artifacts require explicit license/terms review before commercial release.

## 3. Android build toolchain consistency

**Finding SM-BUILD-01 — declared Android Gradle versions are compatible on paper, but build remains unverified.**  
**Status:** CONFIGURATION CHECK PASSED / BUILD UNVERIFIED

Evidence:
- `android/settings.gradle.kts`: Android Gradle Plugin 9.3.1 and Kotlin Gradle Plugin 2.4.20.
- `android/gradle/wrapper/gradle-wrapper.properties`: Gradle 9.5.0.
- Official Android Gradle Plugin compatibility table states AGP 9.3 requires Gradle 9.5.0.
- Official Kotlin Gradle plugin compatibility table states Kotlin 2.4.20–2.4.21 supports Gradle up to 9.7.0 and AGP up to 9.3.1.

This version trio is within the published compatibility ranges. This does not prove Flutter plugin compatibility, successful compilation, or runtime correctness. No Gradle build was run.

## 4. iOS deployment target mismatch

**Finding SM-BUILD-02 — Podfile and Xcode project deployment targets disagree.**  
**Severity:** Medium | **Status:** CONFIRMED FROM CONFIGURATION

Evidence:
- `ios/Podfile` sets `platform :ios, '15.5'` and forces pod targets to 15.5.
- `ios/Runner.xcodeproj/project.pbxproj` contains Runner build configurations with `IPHONEOS_DEPLOYMENT_TARGET = 15.0`.

Impact: app and pod minimum deployment targets are inconsistent. Align the app target, Podfile and supported-device statement; then verify CocoaPods resolution and Xcode build on the intended deployment target. This is a compatibility/configuration risk, not a proven build failure.

## 5. R8 / ProGuard and packaging observations

- `android/app/proguard-rules.pro` contains broad keep rules for Flutter, ObjectBox, AndroidX, ML Kit, TensorFlow, OkHttp and other packages. This may reduce shrink effectiveness and increase artifact size; measure before pruning.
- The file labels several obfuscation settings “Security & Anti-Tampering”. R8 obfuscation is not a tamper-resistance or runtime integrity control; do not market it as anti-tampering protection.
- No minified release APK/AAB, mapping file or R8 configuration analysis was produced.

## 6. CI dependency/security gate

The Android workflow runs pub get, Dart format, Flutter analyze, Flutter tests, APK/AAB builds and artifact uploads. The iOS workflow runs pub get, Flutter tests, CocoaPods and unsigned build. The inspected workflows do not include an explicit dependency vulnerability scan, license/SBOM generation, model-artifact provenance verification or signing-certificate fingerprint assertion. No workflow was run.

## 7. Required actions

1. Add a valid root license file only after the owner confirms the intended license and rights to all included material.
2. Generate an SPDX/CycloneDX SBOM and package-license inventory from the lockfile.
3. Review Syncfusion/ObjectBox commercial entitlements and every model's redistribution/usage terms.
4. Add dependency advisory scanning and license-policy checks to the authorized CI process.
5. Align iOS deployment targets and build against the declared minimum.
6. Retain the Android toolchain versions only after Flutter/plugin build validation.
7. Replace the “anti-tampering” claim with an accurate statement about code shrinking/obfuscation.

## Explicit limitations

No package installation, license download, SBOM generation, advisory scan, Gradle build, CocoaPods install, Xcode build, artifact inspection or legal opinion was performed. Audit remains PARTIAL / NOT COMPLETE. No application source, dependency version, workflow, secret, release or deployment was changed.
