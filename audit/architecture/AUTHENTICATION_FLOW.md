# Authentication Flow — Smriti

## Current flow

```mermaid
flowchart TD
  A[App launch] --> B[AppInitializer]
  B --> C{App lock enabled?}
  C -- Yes --> D[Biometric attempt]
  D -- Success --> H[Home]
  D -- Failure --> E{PIN exists?}
  E -- Yes --> F[PIN verification]
  F -- Valid --> H
  E -- No --> G[Retry biometric path]
  C -- No --> I{PIN exists?}
  I -- Yes --> F
  I -- No --> H
```

## Observations

- No application account or server identity exists.
- Biometric/PIN checks are local device controls.
- PIN hash uses repeated SHA-256 and lacks visible retry throttling.
- Background/resume re-lock behavior is unverified.

## Target

Define one explicit local lock policy, platform biometric prompt, secure PIN KDF, retry backoff, recovery procedure and lifecycle tests. Do not add cloud accounts to the MVP without product need.