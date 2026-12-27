# API Interactions

```mermaid
sequenceDiagram
  participant UI as Flutter UI
  participant RAG as RAGOrchestrator
  participant LLM as LLMService
  participant Secure as SecureStorage
  participant Provider as Remote Provider
  UI->>RAG: Ask query
  RAG->>RAG: Retrieve chunks
  RAG->>LLM: Prompt plus source excerpts
  LLM->>Secure: Read active provider and key
  alt Local provider
    LLM-->>UI: Simulated output in current code
  else BYOK provider
    LLM->>Provider: HTTPS request with query/context
    Provider-->>LLM: Response
    LLM-->>UI: Answer
  end
```

No request was sent during the audit.