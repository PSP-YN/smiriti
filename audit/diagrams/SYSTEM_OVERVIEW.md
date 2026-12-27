# System Overview

```mermaid
flowchart TB
  User[User] --> Flutter[Flutter application]
  Flutter --> Import[Import and extraction]
  Flutter --> Query[Chat and search]
  Import --> Files[App-private files]
  Import --> DB[ObjectBox]
  DB --> RAG[RAG retrieval]
  RAG --> Embeddings[Embedding service]
  RAG --> LLM[LLM service]
  LLM --> LocalStub[Simulated local path]
  LLM --> BYOK[Optional remote providers]
  Flutter --> Android[Android speech/TTS]
  Android --> Speech[Platform speech service]
```

Current source-level overview. The local inference and embedding paths are incomplete.