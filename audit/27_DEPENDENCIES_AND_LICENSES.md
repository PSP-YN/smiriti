# Dependencies and Licenses Review — Smriti

## Declared stack

The pubspec declares Flutter/Dart and dependencies including flutter_bloc, get_it, equatable, file_picker, path_provider, shared_preferences, Syncfusion Flutter PDF, Google ML Kit Text Recognition, ObjectBox, TFLite Flutter, crypto, flutter_secure_storage, local_auth, ffi, http, connectivity_plus, image_picker, image, record, share_plus, build_runner and objectbox_generator.

Exact resolved versions are recorded in pubspec.lock. The manifest declares Dart SDK ^3.3.0 and version 1.0.0+1.

## Licensing findings

- README declares “MIT License — free for personal and commercial use”.
- No root LICENSE or LICENSE.md file was found in the inspected tree.
- Syncfusion Flutter PDF, ObjectBox and model weights may have separate licensing, subscription, redistribution or commercial-use conditions. Entitlement was not verified.
- Hugging Face model repository licences and model-card terms were not downloaded or legally assessed.
- llama.cpp is acknowledged in README but no source/runtime is included in the tree.
- ML Kit, TFLite and platform plugins have their own notices/terms; no complete third-party notice bundle or SBOM was verified.

## Required diligence

1. Add the actual project license file matching the intended license.
2. Generate a full dependency SBOM from the resolved lockfile.
3. Record direct/transitive licenses and obligations.
4. Verify commercial use, redistribution and attribution for every model/runtime.
5. Pin model repository revisions and record model card, hash, license and provenance.
6. Include third-party notices in Android/iOS release artifacts.
7. Review dependency vulnerabilities and update policy.

## Status

No legal entitlement or third-party license compliance is certified. No full SBOM or vulnerability scan was generated.

## Additional license and toolchain verification — 28 December 2026

- GitHub repository metadata returns `license: null`; no root LICENSE/COPYING file exists in the recursive tree despite README's MIT claim. Treat commercial licensing as unresolved.
- pubspec.lock has 164 resolved package entries. It pins package versions/hashes but does not provide license identifiers or an SBOM.
- Syncfusion Flutter PDF/Core resolve to 28.2.12 and ObjectBox packages to 2.5.1; commercial/runtime entitlement remains unverified.
- Android AGP 9.3.1 + Gradle 9.5.0 + Kotlin 2.4.20 are compatible according to published official version ranges, but no build was executed.
- iOS Podfile deployment target 15.5 conflicts with Xcode project target 15.0; align before release.

Detailed evidence: [build/license continuation](./evidence/CONTINUATION_BUILD_LICENSE_REVIEW_2026-12-28.md).
