# Architecture Decision Records — Smriti

These records describe observed decisions and proposed future decisions. They are not evidence of a formal approval process.

## ADR-001 — Local-first mobile architecture

**Status:** Observed  
**Context:** Product thesis is a private personal notebook.  
**Decision:** Flutter client with local ObjectBox and app-private files.  
**Consequence:** Offline operation is possible in principle, but encryption, recovery and model execution must be real and verified.

## ADR-002 — Direct BYOK cloud providers

**Status:** Implemented in source; policy implications unresolved  
**Context:** RemoteLLMService supports OpenAI, Anthropic and Google with user keys.  
**Decision:** Client sends requests directly to provider.  
**Consequence:** Retrieved document excerpts leave the device in cloud mode; consent and privacy claims must make this explicit.

## ADR-003 — ObjectBox local persistence

**Status:** Implemented in source  
**Context:** Documents, chunks, notes, notebooks and chat messages are stored locally.  
**Decision:** Embedded database instead of hosted database.  
**Consequence:** Referential integrity, migrations, encryption and deletion cascades are app responsibilities.

## ADR-004 — Android native llama.cpp integration

**Status:** Proposed but NOT implemented  
**Context:** Code contains JNI/C++ bridge stubs and Dart TODOs.  
**Decision required:** Select one maintained runtime, pin source/build, define supported ABIs and memory tiers.  
**Acceptance:** Real inference in airplane mode with repeatable tests.

## ADR-005 — Embedding model delivery

**Status:** Incomplete  
**Context:** EmbeddingService expects TFLite file not offered in ModelManager.  
**Decision required:** Pin model and tokenizer, document license and deliver integrity-verified artifact.  
**Acceptance:** Deterministic vectors and retrieval benchmark.

## ADR-006 — Keep modular monolith

**Status:** Recommendation  
**Context:** Single-device app has no validated backend requirement.  
**Decision:** Do not introduce microservices or hosted backend before customer evidence requires sync/team features.  
**Acceptance:** Maintain clear service interfaces and testable use cases.