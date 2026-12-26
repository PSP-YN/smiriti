# Smriti — Deployment Guide (Android & iOS)

**Version:** `1.0.0+1` (defined in `pubspec.yaml`)  
**Platforms:** Android 6.0+ (API 23+) · iOS 15.5+  
**Architecture:** Flutter + ObjectBox + Syncfusion PDF + Google ML Kit OCR + Optional BYOK Cloud LLM / Local Models

---

## Build Outputs

| Platform | Artifact | Path |
| :--- | :--- | :--- |
| Android (sideload) | Split Release APKs | `build/app/outputs/flutter-apk/app-*-release.apk` |
| Android (Play Store) | Signed AAB | `build/app/outputs/bundle/release/app-release.aab` |
| iOS (App Store / TestFlight) | Signed IPA (on macOS / Xcode) | `build/ios/ipa/smriti.ipa` |

---

## Android — Google Play Store Submission

### Step 1 — Generate Upload Keystore (once)

```bash
keytool -genkey -v \
  -keystore ~/smriti-upload-keystore.jks \
  -keyalg RSA -keysize 2048 \
  -validity 10000 \
  -alias smriti
```

### Step 2 — Configure Signing

Copy `android/key.properties.example` to `android/key.properties` (gitignored) and fill in your credentials:

```properties
storePassword=<STORE_PASSWORD>
keyPassword=<KEY_PASSWORD>
keyAlias=smriti
storeFile=/absolute/path/to/smriti-upload-keystore.jks
```

Alternatively, `android/app/build.gradle.kts` also accepts CI environment variables: `KEYSTORE_PATH`, `KEY_ALIAS`, `STORE_PASSWORD`, and `KEY_PASSWORD`.

### Step 3 — Verify & Build Release Artifacts

```bash
flutter pub get
dart format --output=none --set-exit-if-changed lib test
flutter analyze --no-fatal-infos
flutter test

# Split APKs for direct ARM64/ARMv7 testing
flutter build apk --release --split-per-abi

# Play Store App Bundle (AAB)
flutter build appbundle --release
```

### Step 4 — Play Console Checklist

- [ ] Upload `app-release.aab` to **Internal Testing** track first
- [ ] Enroll in **Google Play App Signing**
- [ ] Upload screenshots (phone min 2, tablet optional), 512x512 icon, 1024x500 feature graphic
- [ ] Privacy Policy URL (public HTTPS page matching in-app `PrivacyPolicyPage`)
- [ ] **Data Safety Form**: disclose optional BYOK cloud AI queries (OpenAI / Anthropic / Google Gemini) sent directly by user-supplied API keys; no developer telemetry or servers
- [ ] Content Rating questionnaire & Category: **Productivity**

---

## iOS — Apple App Store & TestFlight Submission

> **Note:** Building signed `.ipa` archives requires macOS with Xcode 16+ and an Apple Developer account. A ready-to-run macOS CI workflow is included in `.github/workflows/ios.yml`.

### Step 1 — Install Dependencies on macOS

```bash
flutter pub get
cd ios
pod install --repo-update
cd ..
```

### Step 2 — Configure Signing in Xcode

1. Open `ios/Runner.xcworkspace` in Xcode.
2. Select **Runner → Signing & Capabilities**.
3. Set your **Team** and confirm **Bundle Identifier** (`com.smriti.app.smriti`).
4. Verify `Info.plist` usage descriptions (`NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription`, `NSMicrophoneUsageDescription`, `NSFaceIDUsageDescription`, `ITSAppUsesNonExemptEncryption = false`) and `ios/Runner/PrivacyInfo.xcprivacy`.

### Step 3 — Build IPA & Upload to App Store Connect

```bash
flutter build ipa --release
```

Upload `build/ios/ipa/smriti.ipa` via **Transporter** or **Xcode Organizer → Distribute App → TestFlight & App Store**.

---

## CI/CD Secrets (GitHub Actions)

For automated signed Android builds in `.github/workflows/android.yml`, add these repository secrets:

- `ANDROID_KEYSTORE_BASE64` — base64 of your `.jks` upload keystore
- `ANDROID_KEY_ALIAS`
- `ANDROID_STORE_PASSWORD`
- `ANDROID_KEY_PASSWORD`
