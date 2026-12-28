# DevOps and Deployment Review — Smriti

## Repository automation

- Android workflow YAML includes dependency installation, Dart format check, Flutter analyze, Flutter tests, APK split builds, AAB build and artifact upload.
- iOS workflow YAML includes Flutter tests, CocoaPods installation and unsigned iOS build.
- Workflow presence does not prove enabled status or successful runs.
- No workflow was triggered or enabled during this audit, in accordance with the user's no-Actions/no-unexpected-billing constraint.

## Build and release

- Android Gradle release configuration reads signing properties or environment variables.
- If release signing is not configured, the build selects the debug signing config. This is a release governance defect; release builds should fail closed.
- iOS Runner scaffolding exists; signing and archive behavior are unverified.
- Deployment guide describes APK/AAB and iOS distribution steps, but no artifacts were built or inspected.

## Environment and secrets

- android/key.properties.example is a placeholder template; actual key file is intended to be gitignored.
- CI expects Android signing secrets.
- Provider API keys are stored on-device by SecureStorageService; they were not read or used during this audit.

## Required pipeline gates

1. Dependency lockfile and license/SBOM review.
2. Formatter, analyzer and tests.
3. Static secret scan and dependency vulnerability scan.
4. Model artifact hash/size verification.
5. Signed Android build with required production certificate.
6. Android install/upgrade tests on supported devices.
7. iOS build/signing/archive and privacy-manifest checks.
8. Artifact provenance and release approval.
9. No automatic production deployment or release until explicitly authorized.

## Status

CI configuration exists; CI execution, build reproducibility, signing, artifact provenance and deployment are UNVERIFIED. No deployment or release was performed.

## Online workflow metadata check — 28 December 2026

- Android workflow metadata: `state=active`.
- iOS workflow metadata: `state=active`.
- Queried repository Actions runs endpoint returned an empty run collection; this is not evidence of a passing pipeline and does not establish repository-level Actions permission/billing settings.
- No workflow was triggered, enabled, disabled or edited. No artifact was built.
- Android release build config explicitly falls back to the debug signing config when release signing is absent. Treat this as a release blocker and make the release build fail closed.

See [online platform review](./evidence/CONTINUATION_PLATFORM_REVIEW_2026-12-28.md) and [official Android signing guidance](https://developer.android.com/studio/publish/app-signing).


## Android workflow conditional defect — 28 December 2026

- **SM-CI-01 (High):** `.github/workflows/android.yml` references `secrets.ANDROID_KEYSTORE_BASE64` directly in a step-level `if:` expression. GitHub's official Actions workflow syntax documentation says secrets cannot be directly referenced in `if:` conditionals; map the secret to an environment variable and test `env` instead. This is a confirmed static configuration defect; no workflow was triggered to collect a runtime failure log.
- This is independent of the existing debug-signing fallback: even if the conditional were corrected, release packaging must fail closed without a production signing key and verify the certificate fingerprint.
- Official reference: https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#example-using-secrets.
- No workflow or repository setting was changed.