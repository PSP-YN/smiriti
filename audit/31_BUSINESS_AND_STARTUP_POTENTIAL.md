# Business and Startup Potential — Smriti

**Revised portfolio score: 46/100.** This is a prioritisation score, not a revenue forecast or investment recommendation.

## Customer problem
People have growing collections of PDFs, notes, photos and recordings but need search and Q&A without uploading confidential content. That is a real use case. Student use is easy to understand but willingness to pay is likely constrained by free alternatives and intermittent usage. A stronger hypothesis is a narrow professional workflow where data residency/offline operation and source traceability have measurable value.

## Buyer and users
- Consumer user: student, researcher or professional managing personal reading/notes.
- Potential paid buyer: small professional team handling recurring sensitive documents, if local privacy, auditability and citation correctness are proven.
- Current paying buyer, design partner, usage retention or revenue evidence: none verified.

## Competitive position
This category is already crowded. AnythingLLM Mobile documents on-device Android inference, local/remote model options and document retrieval; LocalRAG! advertises on-device OCR and audio/video transcription with citations and broad file support; Anvit advertises local agentic RAG with hybrid retrieval and cited sources. These competitor claims are not independently benchmarked here, but they establish that “offline document chat with citations” is not sufficient differentiation. See:
- https://docs.anythingllm.com/mobile/overview
- https://play.google.com/store/apps/details?id=app.localrag
- https://play.google.com/store/apps/details?id=com.likhith.anvit

## Current readiness against the commercial thesis
- Product completeness: low for the core AI proposition; inference and transcription are stubs, embedding path is not delivered through app download.
- Privacy differentiation: currently undermined by plaintext app-managed document/database storage, optional cloud mode inconsistency and unverified speech-recognition locality.
- Trustworthiness: not demonstrated; answer and confidence are simulated/heuristic.
- Monetisation: not tested. Generic consumer document chat has many substitutes.
- Delivery risk: high due native ML runtime integration, device compatibility, model licences, PDF/image/audio edge cases and support burden.

## Revenue hypotheses (not validated)
- One-time paid mobile app or optional local model pack for consumers.
- Professional licence for a narrow offline document workflow, priced only after demonstrating repeat usage and measurable time saved.
- Enterprise/on-premise deployment is a later hypothesis; it requires support, security acceptance and update processes that do not exist yet.

## Validation gates
1. Interview 15 users in one target segment and observe the actual document workflow.
2. Test an honest prototype against their existing tools; do not simulate model output.
3. Measure cited-answer accuracy, time-to-find, recurring use, document volume and support burden.
4. Secure three independent paid pilots or paid continuations before treating this as a company candidate.
5. Run a willingness-to-pay test against current competing products and free alternatives.

## Verdict
**Keep as a technical prototype, not a company priority yet.** Do not build more screens or provider options. First make the private local pipeline real and prove a narrow paid workflow. The score was reduced from the preliminary 60/100 because source inspection contradicts the core local-AI/audio feature claims and reveals significant privacy and data-lifecycle gaps.