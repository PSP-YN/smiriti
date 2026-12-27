# User Flows

## Import and query

```mermaid
flowchart TD
  A[Open app] --> B[Unlock if configured]
  B --> C[Home]
  C --> D[Import document]
  D --> E{Supported and extractable?}
  E -- No --> F[Current path may store empty content]
  E -- Yes --> G[Extract and index]
  G --> H[Ask question]
  H --> I{Local model available?}
  I -- Current code --> J[Simulated output]
  I -- Future target --> K[Real local inference]
  K --> L[Answer with verified citations]
```

## Clear data

Current Settings path clears ObjectBox and selected directories but leaves recordings and SharedPreferences state. Target flow must enumerate and verify all app-owned data.