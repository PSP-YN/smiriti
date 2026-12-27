# Privacy and Compliance Review — Smriti

## Data and processing identified

- Imported documents are copied to app-private storage.
- Extracted text, chunks, notes and chat messages are stored in ObjectBox.
- API keys are stored through FlutterSecureStorage.
- Model downloads contact Hugging Face.
- Optional BYOK mode sends the query and retrieved document excerpts to the selected LLM provider.
- Android live SpeechRecognizer is used without an explicit on-device-only requirement.
- Clear All Data does not remove the recordings directory or all SharedPreferences values in the inspected path.

## Disclosure findings

- README and onboarding make broad “100% offline / data never leaves device” claims.
- In-app privacy policy later discloses optional BYOK cloud processing, but its headline and TL;DR remain absolute and misleading for cloud mode.
- Platform speech-recognition locality is not guaranteed by the inspected API call.
- Policy statements about children and no GDPR concerns are legal conclusions not established by source inspection.
- No public policy version history or jurisdiction-specific legal review was verified.

## India and other jurisdictions

The product's operating entity, target markets, age profile, controller/processor roles and data categories require clarification before determining applicable obligations. India’s Digital Personal Data Protection framework and rules, app-store privacy requirements, consumer-protection obligations and any sector-specific rules may apply depending on deployment and use. GDPR/COPPA applicability cannot be determined from code alone.

## Required controls

1. Maintain a data inventory and purpose/legal-basis assessment for each processing mode.
2. Default to local mode; obtain explicit, granular consent before cloud transmission.
3. Disclose provider, data categories, destination and relevant retention terms at the point of activation.
4. Make data deletion/export verifiable, including recordings, preferences and derived records.
5. Publish accurate privacy policy, terms, contact and grievance process.
6. Review children’s use and age-appropriate safeguards before making child-safety claims.
7. Maintain incident response, retention and user-request procedures.

## Status

No legal opinion, privacy impact assessment, data protection audit, store submission review or jurisdictional compliance certification was performed. Compliance status is UNVERIFIED.

## Additional privacy-source verification — 28 December 2026

See [CONTINUATION_PLATFORM_REVIEW_2026-12-28.md](./evidence/CONTINUATION_PLATFORM_REVIEW_2026-12-28.md).

README contains absolute statements that all AI processing is on-device and no data leaves the phone. Source inspection confirms the active provider can be set to OpenAI, Anthropic or Google; the RAG orchestrator builds prompts from retrieved document chunks and the remote service sends those prompts to provider endpoints. The correct disclosure must state that cloud mode transmits user queries and retrieved excerpts, name the selected provider and obtain explicit informed consent before transmission.

The iOS privacy manifest currently declares no collected data. This must be reviewed against actual app behavior, applicable Apple privacy-manifest requirements and the complete third-party SDK data inventory; source inspection alone cannot determine the final store declaration.

No packet capture, provider call, privacy-label submission or legal review was performed.


## Product-flow privacy continuation — 28 December 2026

- **SM-PRIV-02:** Settings `_saveProvider` immediately persists OpenAI/Anthropic/Google selection without a confirmation step that explains query and retrieved-excerpt transmission. A setting selection alone is not a sufficient just-in-time disclosure for sensitive document content.
- **SM-PRIV-03:** the same Privacy Policy screen first says no data is transmitted to any server/cloud service, then later discloses BYOK transmission of queries and note excerpts. Onboarding and Settings repeat absolute offline claims.
- **SM-DATA-01:** Clear All Data removes secure storage, ObjectBox, documents and models, but leaves `recordings/` and ordinary SharedPreferences values. It must not claim a complete wipe until all data classes are covered and verified.

See [product-flow continuation](./evidence/CONTINUATION_PRODUCT_FLOW_REVIEW_2026-12-28.md). No network capture, forensic deletion test or legal review was performed.
