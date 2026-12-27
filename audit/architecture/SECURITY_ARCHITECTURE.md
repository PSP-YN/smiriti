# Security Architecture — Smriti

## Current controls

- FlutterSecureStorage configured for Android encrypted shared preferences and iOS Keychain.
- Android cleartext traffic disabled; app backup disabled.
- API keys stored through platform secure storage.
- Biometric/PIN lock code exists.

## Current gaps

- Source files and ObjectBox store have no application-level encryption wrapper in inspected code.
- PIN uses repeated SHA-256 and no attempt throttling was found.
- Model checksum placeholders bypass verification.
- Cloud BYOK sends document excerpts to provider.
- Speech locality is not guaranteed.
- Delete-all and deletion cascades are incomplete.

## Target controls

Threat-model assets, trust boundaries and abuse cases; encrypt document/database content; use a suitable PIN KDF and rate limiting; verify model provenance; separate local/cloud consent; enforce parser limits; protect logs; implement verified deletion and backup policy.

## Status

Target only. No penetration test, device forensic test or network capture was performed.