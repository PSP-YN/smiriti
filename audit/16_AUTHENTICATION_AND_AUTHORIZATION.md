# Authentication and Authorization Audit — Smriti

## Identity architecture

No user registration, email/password login, OAuth account, server-side identity provider, multi-tenant account model or role-based backend authorization was found in the inspected repository. Smriti currently behaves as a single-device personal application. User-supplied API keys select optional remote model providers; they are not application account credentials.

## Local access controls

- FlutterSecureStorage is configured with Android EncryptedSharedPreferences and iOS Keychain settings.
- A local PIN is stored as a random salt plus repeated SHA-256 digest (10,000 iterations).
- Biometric authentication uses local_auth.
- SplashPage checks app-lock enabled state and PIN presence before navigation.
- Settings can enable biometric app lock after a biometric confirmation and can set/change/remove a PIN.

## Findings

| ID | Severity | Finding |
|---|---|---|
| SM-AUTH-01 | Medium/High | PIN uses repeated SHA-256 rather than a password-specific KDF such as Argon2id, scrypt or PBKDF2 with calibrated work factor. |
| SM-AUTH-02 | Medium | No failed-PIN attempt counter, progressive delay, lockout or tamper-resistant rate limiting is visible. |
| SM-AUTH-03 | Medium | App lock is enforced at startup through SplashPage; background/resume re-lock behavior and lifecycle bypass resistance are unverified. |
| SM-AUTH-04 | Medium | No tested recovery flow exists for users who lose biometric access and forget the PIN. |
| SM-AUTH-05 | Informational | Server RBAC/ABAC is NOT APPLICABLE to the current no-backend architecture. Local data ownership and per-document authorization are not modeled as separate principals. |
| SM-AUTH-06 | Medium | Clear All Data removes secure storage but leaves selected ordinary SharedPreferences state and the recordings directory in the inspected cleanup path. |

## Target design

For a personal offline app, do not add account registration merely for convention. Strengthen local device authentication: use platform-backed authentication, a suitable KDF, retry throttling, secure recovery semantics, explicit lock-on-background policy, and tests for app lifecycle and accessibility. If cloud sync or teams are introduced later, design identity, device enrollment, authorization and end-to-end encryption as a separate security project.

## Verification status

No device-level biometric/PIN bypass test, brute-force test, root/jailbreak test, keychain inspection or account-system test was performed. Local authentication code exists but is not security-certified.

## Additional auth-flow verification — 28 December 2026

- **SM-AUTH-07 (Medium):** Settings `_toggleAppLock(false)` only writes the biometric app-lock flag. If a PIN remains configured, SplashPage still enforces PIN in its `else if (hasPin)` branch when biometric app lock is disabled. The setting and effective gate therefore disagree. Decide whether PIN is an independent lock or subordinate to the app-lock setting, then make the state machine and copy consistent.
- The inspected PIN flow still has no attempt counter, progressive delay or lockout; custom repeated SHA-256 remains a weak bespoke construction relative to a reviewed password KDF.
- Detailed source paths: [CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md](./evidence/CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md).

No device-level authentication bypass test was run.
