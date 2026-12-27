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