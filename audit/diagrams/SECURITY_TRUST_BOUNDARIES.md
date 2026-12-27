# Security Trust Boundaries

```mermaid
flowchart TB
  User[User-controlled documents and prompts]
  subgraph DeviceTrust[Device trust boundary]
    App[Flutter application]
    DB[ObjectBox]
    Files[App-private files]
    Keys[Platform secure storage]
    Native[Android native channels]
  end
  subgraph External[External trust boundary]
    HF[Model hosting]
    LLM[Remote LLM providers]
    Speech[Platform speech service]
  end
  User --> App
  App --> DB
  App --> Files
  App --> Keys
  App --> Native
  App --> HF
  App --> LLM
  Native --> Speech
```

Retrieved document text is untrusted input. Cloud provider and speech boundaries require explicit disclosure and network tests. App-private storage is not proof of encryption.