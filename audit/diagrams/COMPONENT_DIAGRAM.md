# Component Diagram

```mermaid
flowchart LR
  subgraph Presentation
    Home[Home and notes]
    Chat[ChatPage and ChatBloc]
    Import[ImageCapturePage]
    Settings[Settings and models]
  end
  subgraph Domain
    Repo[DocumentRepository]
    RAG[RAGOrchestrator]
  end
  subgraph Data
    DS[DocumentLocalDataSource]
    Store[ObjectBoxStore]
    Files[App-private files]
  end
  subgraph Services
    OCR[OCRService]
    Emb[EmbeddingService]
    LLM[LLMService]
    Remote[RemoteLLMService]
    Models[ModelManager]
  end
  Home --> Store
  Chat --> RAG
  Import --> DS
  Repo --> DS
  DS --> Store
  DS --> Files
  RAG --> Store
  RAG --> Emb
  RAG --> LLM
  LLM --> Remote
  Settings --> Models
  Import --> OCR
```

The diagram includes observed direct store access from UI and is not a recommended target layering.