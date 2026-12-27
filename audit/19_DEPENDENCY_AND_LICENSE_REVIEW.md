# Dependency and License Review — Smriti

## Dependency and provenance checks
The source manifest declares Flutter/Dart, ObjectBox, TFLite, Syncfusion PDF, Google ML Kit, secure storage, local_auth, image and audio packages. The current repository tree inspected for this audit did not contain a root LICENSE file even though README says “MIT License — free for personal and commercial use.” Treat licensing as unresolved until the license text and all third-party/model notices are included.

## Material licensing risks
- **Syncfusion Flutter PDF:** Syncfusion's official terms require either a qualifying Community License or a commercial license. The Community License eligibility terms include less than USD 1 million annual gross revenue, five or fewer developers and ten or fewer employees; there is also an external-capital cap. Reassess eligibility as the company grows and register the project as required for open-source distribution. See https://www.syncfusion.com/products/communitylicense and https://github.com/syncfusion/flutter-widgets/blob/master/packages/syncfusion_flutter_pdf/LICENSE.
- **ObjectBox:** official FAQ says the Dart/Flutter binding is Apache 2.0 while the native runtime uses the ObjectBox Binary License. Review and retain the applicable runtime license before distribution. See https://objectbox.io/faq/.
- **Model weights and tokenizers:** each GGUF/TFLite/Whisper model has its own licence and redistribution/use terms. The repo has no complete model artifact manifest, hashes, provenance, or per-model license inventory.
- **Android/iOS/ML Kit/platform integrations:** inspect transitive native SDK licences, notices, data terms and platform conditions in a reproducible SBOM.

## Required evidence
1. Add an explicit root LICENSE; do not assume README's MIT sentence grants rights to third-party packages or bundled model weights.
2. Add THIRD_PARTY_NOTICES.md and MODEL_CARDS.md with package/model name, immutable version/revision, SHA-256, source, licence, use restrictions and attribution.
3. Generate an SBOM for release dependencies and audit transitive Android/iOS native libraries.
4. Capture Syncfusion Community or commercial licence approval and confirm ObjectBox native runtime terms for intended commercial distribution.
5. Verify all icon, image, font, dataset and model assets are original or properly licensed.

No legal opinion or licence entitlement was verified. A package's availability on pub.dev does not prove unrestricted commercial usage.

## Online lockfile/license and build-tool review — 28 December 2026

- **SM-LIC-01 (High commercial/legal blocker):** README claims MIT, but recursive tree contains no root LICENSE/COPYING file and GitHub repository metadata reports `license: null`. The MIT claim is unsupported until an explicit license and ownership rights are confirmed.
- **SM-DEP-01 (Medium):** pubspec.lock pins 164 package entries with resolved versions and hashes, but no SPDX license inventory, SBOM or advisory scan is included.
- Resolved Syncfusion Flutter PDF/Core version is 28.2.12; ObjectBox packages resolve to 2.5.1. Their commercial/native runtime terms and entitlement remain unverified.
- Android plugin versions appear compatible on paper: AGP 9.3.1 requires Gradle 9.5.0 and the wrapper is 9.5.0; Kotlin Gradle plugin 2.4.20 is within its published compatibility range for Gradle 9.5.0 and AGP 9.3.1. No build was run.
- iOS Podfile sets 15.5 while Xcode project build settings include 15.0. Align the minimum deployment target and verify CocoaPods/Xcode compilation.

See [CONTINUATION_BUILD_LICENSE_REVIEW_2026-12-28.md](./evidence/CONTINUATION_BUILD_LICENSE_REVIEW_2026-12-28.md) and official references in [EXTERNAL_REFERENCES.md](./evidence/EXTERNAL_REFERENCES.md).
