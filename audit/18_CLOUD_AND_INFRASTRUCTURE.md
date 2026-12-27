# Cloud and Infrastructure Review — Smriti

## Current footprint

No first-party backend, cloud database, hosted file store, user account service, serverless function or infrastructure-as-code deployment was identified in the inspected repository. Core storage is local ObjectBox plus app-private files. Network use is limited in the source to optional model downloads and user-selected remote LLM providers, plus platform speech services.

## Infrastructure status

| Component | Current status |
|---|---|
| First-party cloud compute | NOT IMPLEMENTED / not required for current MVP |
| Hosted database | NOT IMPLEMENTED |
| User file storage | Local app-private storage |
| Model hosting | External Hugging Face URLs; immutable revision/hash verification missing |
| Remote inference | Direct BYOK calls from client |
| DNS/TLS/reverse proxy | NOT APPLICABLE to current no-server architecture |
| Monitoring/alerting | No production observability evidence found |
| Backup/DR | No verified backup/restore or recovery plan |
| Cost governance | Provider API usage is user-key based; app hosting cost not applicable, model downloads consume user bandwidth/storage |

## Recommendations

- Keep the MVP serverless from the user's perspective: no app backend until sync/team requirements are validated.
- Use immutable model artifact revisions, verified checksums, signed metadata and a fallback mirror strategy only if license terms permit.
- Define model download size, storage and memory requirements before download.
- Avoid sending document contents to remote services in local-only mode.
- If sync is later required, use opt-in end-to-end encryption and explicit key recovery design.

## Operational costs

No reliable operating-cost estimate is possible from current evidence. There is no first-party hosting bill to measure, but model distribution bandwidth, support, provider API charges (paid by users through their own keys), app-store fees and maintenance still matter. No current billing records were inspected.

## Status

Static infrastructure review only. No cloud account, billing, DNS, hosting or monitoring service was accessed.